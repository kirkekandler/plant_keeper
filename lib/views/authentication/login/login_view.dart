import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../state/auth/models/auth_result.dart';
import '../../../state/auth/providers/authentication_provider.dart';
import '../../components/auth/label_view.dart';
import '../../components/auth/text_field_view.dart';
import '../../constants/app_colors.dart';
import '../../constants/strings.dart';
import '../validators/validators.dart';
import '../widgets/divider_with_margins.dart';

class LoginView extends ConsumerStatefulWidget {
  const LoginView({super.key});

  @override
  _LoginViewState createState() => _LoginViewState();
}

class _LoginViewState extends ConsumerState<LoginView> {

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _attemptLogin() async {
    if (_formKey.currentState!.validate()) {
      final email = _emailController.text;
      final password = _passwordController.text;
      print('Attempting login with email: $email and password: $password');

      final authProvider = ref.read(authenticationProvider.notifier);
      await authProvider.loginWithEmailAndPassword(email, password);
    }
  }

  @override
  Widget build(BuildContext context) {

    final authProvider = ref.watch(authenticationProvider);

    ref.listen(authenticationProvider, (previous, current) {
      // We check if the state is not loading and login failed
      if (current.result == AuthResult.failure && !current.isLoading) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(Strings.wrongEmailOrPassword),
            backgroundColor: Colors.red,
          ),
        );
      }
    });


    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          Strings.appName,
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  // Header text
                  Text(
                    Strings.welcomeToAppName,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const DividerWithMargins(20),
                  Text(
                    Strings.logIntoYourAccount,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(height: 1.5),
                  ),
                  const SizedBox(height: 20),
                  // Email field
                  const LabelView(text: Strings.email),
                  TextFieldView(
                    controller: _emailController,
                    hint: Strings.enterYourEmail,
                    icon: Icons.email_outlined,
                    validator: validateEmail,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),
                  // Password field
                  const LabelView(text: Strings.password),
                  TextFieldView(
                    controller: _passwordController,
                    hint: Strings.enterYourPassword,
                    icon: Icons.lock_outline,
                    obscureText: true,
                    validator: validatePassword,
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: authProvider.isLoading ? null : _attemptLogin,
                      child: authProvider.isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                        Strings.logIn,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(Strings.dontHaveAccount),
                        GestureDetector(
                          onTap: () => context.push("/register"),
                          child: Text(
                            Strings.register,
                            style: TextStyle(
                              color: AppColors.primaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const DividerWithMargins(20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

}