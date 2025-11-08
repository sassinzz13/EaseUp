import 'package:flutter/material.dart';

class SocialButton extends StatelessWidget {
  const SocialButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      height: 40,
      child: ElevatedButton.icon(
        icon: Image.asset("assets/extra/google.png", height: 18),
        label: const Text(
          "Continue with Google",
          style: TextStyle(
            color: Colors.grey,
            fontFamily: 'DMSans',
            fontSize: 10,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        onPressed: () {},
      ),
    );
  }
}
