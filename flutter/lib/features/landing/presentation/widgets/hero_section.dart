import 'package:flutter/material.dart';
import 'package:ezstaf/core/constants/app_colors.dart';
import 'package:ezstaf/core/theme/text_styles.dart';
import 'package:ezstaf/features/landing/presentation/widgets/metric_card.dart';
import 'package:ezstaf/features/landing/presentation/widgets/cta_card.dart';
import 'package:ezstaf/core/constants/asset_paths.dart';
import 'package:go_router/go_router.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;
        final isDesktop = screenWidth >= 1024;
        
        return Container(
          width: double.infinity,
          color: AppColors.background,
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? screenWidth * 0.05 : 20,
            vertical: 40,
          ),
          child: Column(
            children: [
              // Headline
              Text(
                'All jobs. One powerful platform',
                textAlign: TextAlign.center,
                style: AppTextStyles.headline(isDesktop ? 61 : 32),
              ),
              const SizedBox(height: 16),
              // Subheading
              Text(
                'Choose how you want to get started',
                textAlign: TextAlign.center,
                style: AppTextStyles.subheading(isDesktop ? 27 : 18),
              ),
              const SizedBox(height: 40),

              // Metric Cards Row
              Wrap(
                spacing: 16,
                runSpacing: 16,
                alignment: WrapAlignment.center,
                children: const [
                  MetricCard(metric: '50,000+', label: 'Success stories'),
                  MetricCard(metric: '94%', label: 'Job placement rate'),
                  MetricCard(metric: '2 Days', label: 'Avg response time'),
                ],
              ),
              const SizedBox(height: 50),

              // Responsive Content Row/Column
              if (isDesktop)
                IntrinsicHeight(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Left Card (Flex 3)
                      Expanded(
                        flex: 3,
                        child: _buildFindJobsCard(context, left: true),
                      ),
                      const SizedBox(width: 24),
                      // Center Image (Flex 4) - Wrapped in Flexible here
                      Expanded(
                        flex: 4,
                        child: _buildHeroImage(),
                      ),
                      const SizedBox(width: 24),
                      // Right Card (Flex 3)
                      Expanded(
                        flex: 3,
                        child: _buildHireWorkersCard(context, left: false),
                      ),
                    ],
                  ),
                )
              else
                Column(
                  children: [
                    _buildFindJobsCard(context, left: true),
                    const SizedBox(height: 24),
                    _buildHeroImage(), // No Flexible here, will use natural size
                    const SizedBox(height: 24),
                    _buildHireWorkersCard(context, left: false),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFindJobsCard(BuildContext context, {required bool left}) {
    return CTACard(
      icon: const Icon(Icons.work_outline, color: Colors.white, size: 24),
      title: 'Find Jobs Near You',
      subtitle: 'Apply in seconds. Get hired faster',
      borderRadius: BorderRadius.only(
        topLeft: const Radius.circular(32),
        topRight: const Radius.circular(32),
        bottomLeft: Radius.circular(left ? 32 : 0),
        bottomRight: Radius.circular(left ? 0 : 32),
      ),
      tags: const [
        CTACardTag(label: 'Verified by Aadhaar', icon: Icons.verified_user_outlined),
        CTACardTag(label: 'AI Resume Builder', icon: Icons.auto_awesome_outlined),
        CTACardTag(label: 'Smart Job Matching (80%)', icon: Icons.analytics_outlined),
        CTACardTag(label: 'Jobs Near You', icon: Icons.location_on_outlined),
      ],
      buttonText: "Let's find job",
      onButtonPressed: () => context.push('/signup'),
      isPrimary: true,
    );
  }

  Widget _buildHireWorkersCard(BuildContext context, {required bool left}) {
    return CTACard(
      icon: const Icon(Icons.business_outlined, color: Colors.white, size: 24),
      title: 'Hire Skilled Workers',
      subtitle: 'Find verified talent near you',
      borderRadius: BorderRadius.only(
        topLeft: const Radius.circular(32),
        topRight: const Radius.circular(32),
        bottomLeft: Radius.circular(left ? 32 : 0),
        bottomRight: Radius.circular(left ? 0 : 32),
      ),
      tags: const [
        CTACardTag(label: 'Verified Workers Access', icon: Icons.groups_outlined),
        CTACardTag(label: 'AI Candidate Matching', icon: Icons.bolt_outlined),
        CTACardTag(label: 'Instant Job Posting', icon: Icons.business_center_outlined),
        CTACardTag(label: 'Hiring Analytics', icon: Icons.bar_chart_outlined),
      ],
      buttonText: 'Get hire perfect one',
      onButtonPressed: () => context.push('/signup'),
      isPrimary: false,
    );
  }

  Widget _buildHeroImage() {
    // Return the image without Flexible, so it can be wrapped by the caller if needed
    return Image.asset(
      AssetPaths.heroAvatar,
      fit: BoxFit.contain,
    );
  }
}
