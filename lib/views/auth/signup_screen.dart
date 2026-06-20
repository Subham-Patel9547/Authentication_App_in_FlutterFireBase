import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../utils/validators.dart';
import '../../viewmodel/auth_viewmodel.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  final confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authVM = Provider.of<AuthViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Signup")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(
                controller: emailController,
                hintText: "Email",
                validator: Validators.emailValidator,
              ),

              const SizedBox(height: 15),

              CustomTextField(
                controller: passwordController,
                hintText: "Password",
                obscureText: true,
                validator: Validators.passwordValidator,
              ),

              const SizedBox(height: 15),

              CustomTextField(
                controller: confirmPasswordController,
                hintText: "Confirm Password",
                obscureText: true,
                validator: (value) {
                  if (value != passwordController.text) {
                    return "Passwords do not match";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              CustomButton(
                title: "Signup",
                loading: authVM.loading,
                onPressed: () async {
                  if (!_formKey.currentState!.validate()) {
                    return;
                  }

                  String? error = await authVM.signup(
                    emailController.text.trim(),
                    passwordController.text.trim(),
                  );

                  if (!mounted) return;

                  if (error == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Account Created Successfully"),
                      ),
                    );

                    Navigator.pop(context);
                  } else {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(error)));
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
