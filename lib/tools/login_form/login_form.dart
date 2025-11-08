import 'package:flutter/material.dart';
import 'login_field.dart';
import 'social_button.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Email Field
        const LoginField(label: 'Email / Contact Number', icon: Icons.person),
        const SizedBox(height: 15),

        // Password Field
        const LoginField(
          label: 'Password',
          icon: Icons.lock,
          obscureText: true,
        ),
        const SizedBox(height: 5), // smaller space

        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 55),
          child: Divider(color: Colors.white, thickness: 1),
        ),

        const SizedBox(height: 25),

        // Login Button
        SizedBox(
          width: 260,
          height: 45,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF268C33),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            onPressed: () {},
            child: const Text(
              "Login",
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 16,
                color: Colors.white,
              ),
            ),
          ),
        ),

        const SizedBox(height: 15),

        // Forgot password
        const Text(
          "Forgot your password?",
          style: TextStyle(
            fontFamily: 'DMSans',
            fontSize: 14,
            color: Colors.white,
            decoration: TextDecoration.underline,
            decorationColor: Colors.white,
          ),
        ),

        const SizedBox(height: 25),

        // "Or connect with"
        const Text(
          "Or connect with",
          style: TextStyle(
            fontFamily: 'DMSans',
            fontSize: 10,
            color: Colors.white,
          ),
        ),

        const SizedBox(height: 15),

        // Google Button
        const SocialButton(),

        const SizedBox(height: 35),

        // Sign-up Text
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              "Don’t have an account?",
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 12,
                color: Colors.white,
              ),
            ),
            SizedBox(width: 5),
            Text(
              "Sign up",
              style: TextStyle(
                fontFamily: 'DMSans',
                fontSize: 12,
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
