import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plant_keeper/state/is_loading/providers/is_loading_provider.dart';
import 'package:plant_keeper/views/authentication/login/login_view.dart';
import '../../state/auth/providers/is_logged_in_provider.dart';
import 'components/loading/loading_screen.dart';
import 'main/main_view.dart';

class AuthView extends StatelessWidget {
  const AuthView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer(builder: (context, ref, child) {

      ref.listen(isLoadingProvider, (_, isLoading) {
        if (isLoading) {
          LoadingScreen.instance().show(context: context);
        } else {
          LoadingScreen.instance().hide();
        }
      });

      final isLoggedIn = ref.watch(isLoggedInProvider);
      if (isLoggedIn) {
        return const MainView();
      } else {
        return const LoginView();
      }
    });
  }
}