import 'package:flutter/material.dart';
import 'package:ezstaf/core/constants/app_colors.dart';
import 'package:ezstaf/core/constants/asset_paths.dart';
import 'package:ezstaf/core/theme/text_styles.dart';
import 'package:ezstaf/widgets/common/responsive_layout.dart';
import 'package:ezstaf/features/landing/presentation/widgets/hero_section.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveLayout.isDesktop(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Custom Branding Header (Centered)
            Padding(
              padding: const EdgeInsets.only(
                top: 60,
                bottom: 20,
              ),
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Logo Area (353x101)
                    Container(
                      width: 353,
                      height: 101,
                      alignment: Alignment.center,
                      child: Image.asset(
                        AssetPaths.logoPng,
                        width: 353,
                        height: 101,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) => const Text(
                          'EzStaf',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 32,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16), // Precise 16px gap
                    // Tagline Area (353x25)
                    SizedBox(
                      width: 353,
                      height: 25,
                      child: Text(
                        'Work opportunities, one tap away',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.body(21).copyWith(
                          color: const Color(0xFF666666),
                          height: 1.2, // 120% line-height
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const HeroSection(),
          ],
        ),
      ),
    );
  }
}
