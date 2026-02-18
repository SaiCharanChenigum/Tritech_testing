import 'package:flutter/material.dart';
import 'package:ezstaf/features/auth/presentation/widgets/signup_card.dart';
import 'package:ezstaf/features/auth/presentation/widgets/auth_scaffold.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AuthScaffold(
      child: SignupGlassCard(),
    );
  }
}
