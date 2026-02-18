import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:ezstaf/features/auth/presentation/widgets/signup_form_content.dart';

class SignupGlassCard extends StatelessWidget {
  const SignupGlassCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(32),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 120, sigmaY: 120),
        child: Container(
          decoration: BoxDecoration(
            // Using the hex color #EFEEFE with some transparency to make the blur visible
            color: const Color(0xB3EFEEFE),
            borderRadius: BorderRadius.circular(32),
            border: Border.all(
              color: Colors.white.withAlpha(51), // 0.2 * 255 = 51
              width: 1,
            ),
          ),
          child: const SignupFormContent(),
        ),
      ),
    );
  }
}
