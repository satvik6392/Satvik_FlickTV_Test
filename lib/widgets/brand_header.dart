import 'package:flutter/material.dart';
import '../app_text_styles.dart';

class BrandHeader extends StatelessWidget {
  const BrandHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          'assets/wallet.png',
          width: 100,
          height: 100,
        ),
        const SizedBox(height: 12),
        const Text('blinkit', style: AppTextStyles.brandName),
        const SizedBox(height: 2),
        const Text('MONEY', style: AppTextStyles.brandTitle),
      ],
    );
  }
}
