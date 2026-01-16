import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../state/auth/models/auth_result.dart';
import '../../../state/auth/providers/authentication_provider.dart';
import '../../../state/auth/providers/is_logged_in_provider.dart';
import '../../components/auth/label_view.dart';
import '../../components/auth/text_field_view.dart';
import '../../constants/app_colors.dart';
import '../../constants/strings.dart';
import '../validators/validators.dart';
import '../widgets/divider_with_margins.dart';

class RegisterView extends ConsumerStatefulWidget {
  const RegisterView({super.key});

  @override
  RegisterViewState createState() => RegisterViewState();
}

class RegisterViewState extends ConsumerState<RegisterView> {

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _attemptRegister() async {
    if (_formKey.currentState!.validate()) {
      final name = _nameController.text;
      final email = _emailController.text;
      final password = _passwordController.text;
      print('name: $name, email: $email, password: $password');

      final authProvider = ref.read(authenticationProvider.notifier);
      await authProvider.registerWithEmailAndPassword(
        name: name,
        email: email,
        password: password,
      );;
    }
  }

  @override
  Widget build(BuildContext context) {

    ref.listen(isLoggedInProvider, (_, isLoggedIn){
      context.pop();
    });

    ref.listen(authenticationProvider, (previous, current) {
      // We check if the state is not loading and login failed
      if (current.result == AuthResult.userAlreadyExists && !current.isLoading) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("User already exists."),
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
        iconTheme: const IconThemeData(color: Colors.black),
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
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 40),
                  // Header text
                  Text(
                    Strings.signUp,
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  const DividerWithMargins(20),
                  const LabelView(text: 'Name'),
                  TextFieldView(
                    controller: _nameController,
                    hint: 'Enter your name',
                    icon: Icons.lock_outline,
                    obscureText: true,
                    validator: validateName,
                  ),
                  const SizedBox(height: 16),
                  // Email field
                  const LabelView(text: 'Email'),
                  TextFieldView(
                    controller: _emailController,
                    hint: 'Enter your email',
                    icon: Icons.email_outlined,
                    validator: validateEmail,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),
                  // Password field
                  const LabelView(text: 'Password'),
                  TextFieldView(
                    controller: _passwordController,
                    hint: 'Enter your password',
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
                      onPressed: _attemptRegister,
                      child: const Text(
                        "Register",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const DividerWithMargins(20),
                  //const LoginViewSignupLinks(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}