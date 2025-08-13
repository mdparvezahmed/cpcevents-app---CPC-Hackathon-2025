import 'package:flutter/material.dart';

class SocialLoginButtons extends StatelessWidget {
  final void Function()? onGoogle;
  final void Function()? onFacebook;

  const SocialLoginButtons({super.key, this.onGoogle, this.onFacebook});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Or SignUp With"),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: Image.asset(
                'assets/icons/google.png',
                height: 36,
                width: 36,
              ),
              onPressed: onGoogle,
              tooltip: 'Google',
            ),
            const SizedBox(width: 24),
            IconButton(
              icon: Image.asset(
                'assets/icons/facebook.png',
                height: 36,
                width: 36,
              ),
              onPressed: onFacebook,
              tooltip: 'Facebook',
            ),
          ],
        ),
      ],
    );
  }
}
