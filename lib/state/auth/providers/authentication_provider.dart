import 'package:plant_keeper/service/push_notification/push_notification_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../user_info/backend/user_info_storage.dart';
import '../backend/authenticator.dart';
import '../models/auth_result.dart';
import '../models/auth_state.dart';

part 'authentication_provider.g.dart';

@riverpod
class Authentication extends _$Authentication {
  final _authenticator = const Authenticator();
  final _userInfoStorage = const UserInfoStorage();

  @override
  AuthState build() {
    if (_authenticator.isAlreadyLoggedIn) {
      return AuthState(
        result: AuthResult.success,
        isLoading: false,
        userId: _authenticator.userId,
      );
    }
    return AuthState.unknown();
  }

  Future<void> loginWithEmailAndPassword(String email, String password) async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(seconds: 3));

    final result = await _authenticator.loginWithEmailAndPassword(
      email,
      password,
    );

    final userId = _authenticator.userId;

    String? token = await PushNotificationService().getFcmToken();

    if (userId != null && token != null) {
      saveUserInfo(userId: userId, fcmToken: token);
    }

    state = AuthState(
      result: result,
      isLoading: false,
      userId: _authenticator.userId,
    );
  }

  Future<void> logOut() async {
    await _authenticator.logOut();
    state = AuthState.unknown();
  }

  Future<void> registerWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(seconds: 3));

    final result = await _authenticator.registerWithEmailAndPassword(
      email,
      password,
    );

    final userId = _authenticator.userId;

    String? token = await PushNotificationService().getFcmToken();

    if (result == AuthResult.success && userId != null) {
      saveUserInfo(userId: userId, email: email, name: name, fcmToken: token);
    }

    state = AuthState(
      result: result,
      isLoading: false,
      userId: _authenticator.userId,
    );
  }


  Future<void> saveUserInfo({required String userId, String? email, String? name, String? fcmToken}) {
    return _userInfoStorage.saveOrUpdateUserInfo(
      userId: userId,
      displayName: name,
      email: email,
      fcmToken: fcmToken
    );
  }

}
