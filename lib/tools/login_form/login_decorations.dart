import 'package:flutter/material.dart';
import 'package:easeup/tools/login_form/login_form.dart';

class LoginDecorations extends StatelessWidget {
  const LoginDecorations({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background
        Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/backgrounds/background.png"),
              fit: BoxFit.cover,
            ),
          ),
        ),

        // Logo
        const Align(
          alignment: Alignment(0, -0.7),
          child: Image(
            image: AssetImage("assets/logo/logo.png"),
            width: 120,
          ),
        ),

        // Title
        Align(
          alignment: const Alignment(0, -0.5),
          child: Transform.rotate(
            angle: -0.2,
            child: const Text(
              "EaseUp",
              style: TextStyle(
                fontFamily: 'YellowTail',
                fontSize: 50,
                color: Colors.white,
                shadows: [
                  Shadow(
                    blurRadius: 0,
                    offset: Offset(2, 2),
                    color: Colors.grey,
                  ),
                ],
              ),
            ),
          ),
        ),

        // Tagline
        const Align(
          alignment: Alignment(0, -0.3),
          child: Text(
            "Your calm space, anytime.",
            style: TextStyle(
              fontFamily: 'DMSans',
              fontSize: 16,
              color: Colors.white,
            ),
          ),
        ),

        // Login form
        const Align(
          alignment: Alignment(0, 0.05),
          child: LoginForm(),
        ),

        // Leaves
        Align(
          alignment: const Alignment(-0.64, 0.33),
          child: Transform.rotate(
            angle: 1.60,
            child: Image.asset('assets/extra/leaf.png', width: 40, height: 50),
          ),
        ),
        Align(
          alignment: const Alignment(0.67, 0.39),
          child: Transform.rotate(
            angle: -1.55,
            child: Image.asset('assets/extra/leaf.png', width: 40, height: 50),
          ),
        ),

        // Forgot password
        const Align(
          alignment: Alignment(0, 0.48),
          child: Text(
            "Forgot your password?",
            style: TextStyle(
              fontFamily: 'DMSans',
              fontSize: 14,
              color: Colors.white,
              decoration: TextDecoration.underline,
              decorationColor: Colors.white,
            ),
          ),
        ),

        // Google login
        const Align(
          alignment: Alignment(0, 0.60),
          child: Text(
            "Or connect with",
            style: TextStyle(
              fontFamily: 'DMSans',
              fontSize: 10,
              color: Colors.white,
            ),
          ),
        ),

        Align(
          alignment: const Alignment(0, 0.72),
          child: SizedBox(
            width: 170,
            height: 40,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.white,
              ),
              onPressed: () {},
              child: const Padding(
                padding: EdgeInsets.only(left: 25),
                child: Text(
                  "Continue with Google",
                  style: TextStyle(
                    color: Colors.grey,
                    fontFamily: 'DMSans',
                    fontSize: 9,
                  ),
                ),
              ),
            ),
          ),
        ),

        Align(
          alignment: const Alignment(-0.25, 0.70),
          child: Image.asset("assets/extra/google.png", height: 20),
        ),

        // Sign-up
        const Align(
          alignment: Alignment(-0.2, 0.9),
          child: Text(
            "Don't have an account?",
            style: TextStyle(
              fontFamily: 'DMSans',
              fontSize: 12,
              color: Colors.white,
            ),
          ),
        ),
        const Align(
          alignment: Alignment(0.37, 0.9),
          child: Text(
            "Sign up",
            style: TextStyle(
              fontFamily: 'DMSans',
              fontSize: 12,
              color: Colors.green,
            ),
          ),
        ),
      ],
    );
  }
}
