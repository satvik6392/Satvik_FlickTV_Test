import 'package:flutter/material.dart';
import '../app_text_styles.dart';

class BottomTagline extends StatelessWidget {
  const BottomTagline({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Text(
          'Enjoy seamless one tap payments',
          style: AppTextStyles.bottomTagline,
        ),
      ),
    );
  }
}
