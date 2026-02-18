import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ezstaf/core/constants/app_colors.dart';
import 'package:ezstaf/core/routes/app_router.dart';
import 'package:ezstaf/features/auth/presentation/widgets/hero_illustration.dart';
import 'package:ezstaf/features/auth/presentation/widgets/auth_scaffold.dart';

class VerifyIdentityCard extends StatelessWidget {
  const VerifyIdentityCard({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(32),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 120, sigmaY: 120),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xB3EFEEFE),
            borderRadius: BorderRadius.circular(32),
            border: Border.all(
              color: Colors.white.withAlpha(51),
              width: 1,
            ),
          ),
          child: const VerifyIdentityContent(),
        ),
      ),
    );
  }
}

class VerifyIdentityContent extends StatefulWidget {
  const VerifyIdentityContent({super.key});

  @override
  State<VerifyIdentityContent> createState() => _VerifyIdentityContentState();
}

class _VerifyIdentityContentState extends State<VerifyIdentityContent> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      HeroStateProvider.of(context)?.value = HeroState.otpVerified;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final double padding = w * 0.085; // ~48px
        const double gapSmall = 16;
        const double gapMedium = 24;
        const double gapLarge = 32;

        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.fromLTRB(padding, padding / 1.5, padding, padding / 1.5),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 1. Header Section
                const Text(
                  'Verify your identity',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w700,
                    fontSize: 32,
                    height: 1.2,
                    color: Color(0xFF252525),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Enter your Aadhaar number to verify your identity instantly.',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: Color(0xFF494949),
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: gapLarge),

                // 2. Aadhaar Input
                TextFormField(
                  keyboardType: TextInputType.number,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: Color(0xFF252525),
                  ),
                  decoration: InputDecoration(
                    labelText: 'Aadhaar Number',
                    hintText: 'Enter 12-digit Aadhaar number',
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Color(0xFF8E8E8E)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Color(0xFF8E8E8E)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: AppColors.primary, width: 2),
                    ),
                    labelStyle: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF8E8E8E),
                    ),
                  ),
                ),
                const SizedBox(height: gapSmall),
                
                // 3. Security Note
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.lock_outline, size: 14, color: Color(0xFF494949)),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'Your data is secure and encrypted.',
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                          color: Color(0xFF494949),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: gapMedium),

                // 4. Benefits List
                _buildBenefitItem('Instant profile verification'),
                _buildBenefitItem('Access to premium jobs'),
                _buildBenefitItem('Trusted by top employers'),
                
                const SizedBox(height: gapLarge),

                // 5. Get OTP Button
                Container(
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(32),
                      onTap: () {
                        // Handle OTP Verification Logic
                      },
                      child: const Center(
                        child: Text(
                          'Get OTP',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: gapSmall),

                // 6. Skip Button
                Center(
                  child: TextButton(
                    onPressed: () {
                      // Skip logic or navigate to dashboard/home
                    },
                    child: const Text(
                      'Skip for now',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        color: Color(0xFF494949),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBenefitItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          const Icon(Icons.check_circle_outline, size: 18, color: AppColors.primary),
          const SizedBox(width: 10),
          Text(
            text,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
              fontSize: 14,
              color: Color(0xFF252525),
            ),
          ),
        ],
      ),
    );
  }
}
