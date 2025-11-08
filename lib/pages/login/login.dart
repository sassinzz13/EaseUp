import 'package:easeup/tools/login_form/login_form.dart';
import 'package:flutter/material.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/backgrounds/background.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 40),
                  _LogoSection(),
                  SizedBox(height: 10),
                  LoginForm(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LogoSection extends StatelessWidget {
  const _LogoSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset("assets/logo/logo.png", width: 120),
        Transform.rotate(
          angle: -0.2,
          child: const Text(
            "EaseUp",
            style: TextStyle(
              fontFamily: 'YellowTail',
              fontSize: 50,
              color: Colors.white,
              shadows: [Shadow(offset: Offset(2, 2), color: Colors.grey)],
            ),
          ),
        ),
        const SizedBox(height: 5),
        const Text(
          "Your calm space, anytime.",
          style: TextStyle(
            fontFamily: 'DMSans',
            fontSize: 16,
            color: Colors.white,
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 55),
          child: Divider(color: Colors.white, thickness: 1),
        ),
      ],
    );
  }
}
