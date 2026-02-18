import 'package:flutter/material.dart';
import 'package:ezstaf/core/constants/app_colors.dart';
import 'package:ezstaf/core/theme/text_styles.dart';
import 'package:ezstaf/widgets/common/ez_button.dart';

class CTACardTag {
  final String label;
  final IconData icon;

  const CTACardTag({required this.label, required this.icon});
}

class CTACard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget icon;
  final List<CTACardTag> tags;
  final String buttonText;
  final VoidCallback onButtonPressed;
  final bool isPrimary;
  final BorderRadius? borderRadius;

  const CTACard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.tags,
    required this.buttonText,
    required this.onButtonPressed,
    this.isPrimary = true,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 288),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F6FF),
        borderRadius: borderRadius ?? const BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(0),
        ),
        border: Border.all(color: const Color(0xFFC2BEFE), width: 1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // Wrap content height
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(
                  color: Color(0xFF2828B0),
                  shape: BoxShape.circle,
                ),
                child: Center(child: icon),
              ),
              const SizedBox(width: 16),
              Expanded( // Allow title/subtitle to wrap
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.body(24, color: AppColors.darkText, fontWeight: FontWeight.w600).copyWith(
                        fontFamily: 'Poppins',
                      ),
                    ),
                    Text(
                      subtitle,
                      style: AppTextStyles.body(14, color: AppColors.greyText).copyWith(
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Tags Wrap
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: tags.map((tag) => _buildTag(tag)).toList(),
          ),
          const SizedBox(height: 24), // Minimum gap before button
          EzButton(
            text: buttonText,
            onPressed: onButtonPressed,
            width: double.infinity,
            height: 56,
            trailingIcon: const Icon(Icons.arrow_forward, color: Colors.white, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildTag(CTACardTag tag) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFC2BEFE), width: 0.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(tag.icon, size: 16, color: const Color(0xFF2828B0)),
          const SizedBox(width: 6),
          Text(
            tag.label,
            style: AppTextStyles.body(12, color: const Color(0xFF2828B0)).copyWith(
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }
}
