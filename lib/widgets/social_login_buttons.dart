
import 'package:flutter/material.dart';


class SocialLoginButtons extends StatelessWidget {
  const SocialLoginButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        _SocialButton(icon:  "google"),
        SizedBox(width: 16),
        _SocialButton(icon: "facebook"),
        SizedBox(width: 16),
        _SocialButton(icon: "twitter"),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  final String icon;
  const _SocialButton({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 3,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 60,
        width: 90,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Image.asset('assets/icons/$icon.png',
            height: 32,
            width: 32,
          ),
        ),
      ),
    );
  }
}
