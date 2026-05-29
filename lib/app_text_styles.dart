import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  static const TextStyle brandName = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.white,
    letterSpacing: 0.5,
    height: 1.2,
  );

  static const TextStyle brandTitle = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w900,
    color: AppColors.white,
    letterSpacing: 1.5,
    height: 1.1,
  );

  static const TextStyle featureTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
    height: 1.3,
  );

  static const TextStyle featureDescription = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.whiteSecondary,
    height: 1.4,
  );

  static const TextStyle buttonText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
    letterSpacing: 0.3,
  );

  static const TextStyle giftCardTitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
    height: 1.3,
  );

  static const TextStyle giftCardDescription = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.whiteSecondary,
    height: 1.3,
  );

  static const TextStyle bottomTagline = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w800,
    color: Colors.grey,
    height: 1.2,
  );
}
