import 'package:flutter/material.dart';
import '../app_colors.dart';
import '../app_text_styles.dart';

class FeatureCard extends StatelessWidget {
  final String iconAsset;
  final String title;
  final String description;

  const FeatureCard({
    super.key,
    required this.iconAsset,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardBorder, width: 0.5),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              iconAsset,
              width: 56,
              height: 56,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.featureTitle),
                const SizedBox(height: 4),
                Text(description, style: AppTextStyles.featureDescription),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
