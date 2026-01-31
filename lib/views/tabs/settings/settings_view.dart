import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../state/auth/providers/authentication_provider.dart';
import '../../constants/strings.dart';
import '../../dialogs/alert_dialog_model.dart';
import '../../dialogs/logout_dialog.dart';

class SettingsView extends ConsumerStatefulWidget {
  const SettingsView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SettingsViewState();
}

class _SettingsViewState extends ConsumerState<SettingsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: const Text(
            Strings.settings,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
        centerTitle: false,
        elevation: 4,
        backgroundColor: const Color(0xFF7CA982),
        actions: [IconButton(onPressed: () async {
          final shouldLogOut = await LogoutDialog()
              .present(context)
              .then((value) => value ?? false);
          if (shouldLogOut) {
            await ref.read(authenticationProvider.notifier).logOut();
          }
        }, icon: const Icon(Icons.logout, color: Colors.white))
        ],
      ),
    );
  }
}
