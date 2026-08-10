import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/primary_button.dart';
import '../../routes/app_routes.dart';
import '../../api/api_service.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool hidePassword = true;
  bool rememberMe = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 40),

                CircleAvatar(
                  radius: 45,
                  backgroundColor: AppColors.primary,
                  child: const Icon(
                    Icons.water_drop,
                    size: 45,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "HeavyGuard",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "AI Powered Water Quality Assessment",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 45),

                CustomTextField(
                  hintText: "Email",
                  icon: Icons.email_outlined,
                  controller: emailController,
                ),

                const SizedBox(height: 20),

                CustomTextField(
                  hintText: "Password",
                  icon: Icons.lock_outline,
                  controller: passwordController,
                  obscureText: hidePassword,
                  suffixIcon: IconButton(
                    icon: Icon(
                      hidePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        hidePassword = !hidePassword;
                      });
                    },
                  ),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Checkbox(
                      value: rememberMe,
                      onChanged: (value) {
                        setState(() {
                          rememberMe = value ?? false;
                        });
                      },
                    ),
                    const Text("Remember Me"),
                  ],
                ),

                const SizedBox(height: 15),

PrimaryButton(
  text: "Login",
  onPressed: () async {

    try {

      final response = await ApiService().login(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );


      if(response["success"] == true) {

        Navigator.pushReplacementNamed(
          context,
          AppRoutes.home,
        );

      } else {

        ScaffoldMessenger.of(context)
        .showSnackBar(
          SnackBar(
            content: Text(
              response["message"] ?? "Login Failed",
            ),
          ),
        );

      }


    } catch(e) {

      ScaffoldMessenger.of(context)
      .showSnackBar(
        SnackBar(
          content: Text(
            "Server Error: $e",
          ),
        ),
      );

    }

  },
),

                const SizedBox(height: 35),

                const Divider(),

                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.register,
                    );
                  },
                  child: const Text(
                    "Create Account",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}