import 'package:flutter/material.dart';
import 'package:ezstaf/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:ezstaf/features/auth/presentation/widgets/verify_identity_card.dart';

class VerifyIdentityScreen extends StatelessWidget {
  const VerifyIdentityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AuthScaffold(
      child: VerifyIdentityCard(),
    );
  }
}
