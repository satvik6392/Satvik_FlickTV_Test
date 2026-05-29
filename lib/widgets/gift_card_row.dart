import 'package:flutter/material.dart';
import '../app_colors.dart';
import '../app_text_styles.dart';

class GiftCardRow extends StatelessWidget {
  const GiftCardRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.giftCardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.giftCardBorder, width: 0.5),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              'assets/gift.png',
              width: 44,
              height: 44,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Claim Gift Card', style: AppTextStyles.giftCardTitle),
                const SizedBox(height: 2),
                Text(
                  'Enter gift card details to claim your gift card',
                  style: AppTextStyles.giftCardDescription,
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.whiteSubtle,
            size: 24,
          ),
        ],
      ),
    );
  }
}
