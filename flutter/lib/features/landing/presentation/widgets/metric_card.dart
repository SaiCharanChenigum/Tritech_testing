import 'package:flutter/material.dart';
import 'package:ezstaf/core/constants/app_colors.dart';
import 'package:ezstaf/core/theme/text_styles.dart';

class MetricCard extends StatelessWidget {
  final String metric;
  final String label;

  const MetricCard({
    super.key,
    required this.metric,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180, // Standardized width for better label flow
      height: 110, // Standardized height for row consistency
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.background.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary.withOpacity(0.3), width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            metric,
            textAlign: TextAlign.center,
            style: AppTextStyles.body(24, color: AppColors.darkText, fontWeight: FontWeight.w600).copyWith(
              fontFamily: 'Poppins',
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.body(14, color: AppColors.greyText, fontWeight: FontWeight.w400).copyWith(
              fontFamily: 'Poppins',
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
