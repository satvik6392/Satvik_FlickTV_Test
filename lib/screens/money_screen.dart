import 'dart:math';
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import '../app_colors.dart';
import '../app_text_styles.dart';
import '../animations/entrance_animation.dart';
import '../widgets/top_bar.dart';
import '../widgets/feature_card.dart';
import '../widgets/add_money_button.dart';
import '../widgets/gift_card_row.dart';
import '../widgets/bottom_tagline.dart';

class MoneyScreen extends StatefulWidget {
  const MoneyScreen({super.key});

  @override
  State<MoneyScreen> createState() => _MoneyScreenState();
}

class _MoneyScreenState extends State<MoneyScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final EntranceAnimation _anim;
  late final ConfettiController _leftConfetti;
  late final ConfettiController _rightConfetti;
  bool _confettiFired = false;

  static const _confettiColors = [
    Color(0xFFFFD700),
    Color(0xFFFFA500),
    Color(0xFF2DB540),
    Color(0xFFFF6B6B),
    Color(0xFF4ECDC4),
    Color(0xFFFFE66D),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: EntranceAnimation.totalDuration,
      vsync: this,
    );
    _anim = EntranceAnimation(_controller);

    _leftConfetti = ConfettiController(
      duration: const Duration(milliseconds: 1500),
    );
    _rightConfetti = ConfettiController(
      duration: const Duration(milliseconds: 1500),
    );

    _controller.addListener(_checkConfettiTrigger);
    _controller.forward();
  }

  void _checkConfettiTrigger() {
    if (!_confettiFired &&
        _controller.value >= EntranceAnimation.confettiTrigger) {
      _confettiFired = true;
      _leftConfetti.play();
      _rightConfetti.play();
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_checkConfettiTrigger);
    _controller.dispose();
    _leftConfetti.dispose();
    _rightConfetti.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Stack(
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, _) => _buildBody(context),
            ),
            _buildLeftConfetti(),
            _buildRightConfetti(),
          ],
        ),
      ),
    );
  }

  Widget _buildLeftConfetti() {
    return Align(
      alignment: const Alignment(-1.0, 0.0),
      child: ConfettiWidget(
        confettiController: _leftConfetti,
        blastDirection: -pi / 3,
        blastDirectionality: BlastDirectionality.directional,
        shouldLoop: false,
        numberOfParticles: 25,
        emissionFrequency: 0.06,
        maxBlastForce: 28,
        minBlastForce: 10,
        gravity: 0.12,
        particleDrag: 0.05,
        colors: _confettiColors,
      ),
    );
  }

  Widget _buildRightConfetti() {
    return Align(
      alignment: const Alignment(1.0, 0.0),
      child: ConfettiWidget(
        confettiController: _rightConfetti,
        blastDirection: -(pi - pi / 3),
        blastDirectionality: BlastDirectionality.directional,
        shouldLoop: false,
        numberOfParticles: 25,
        emissionFrequency: 0.06,
        maxBlastForce: 28,
        minBlastForce: 10,
        gravity: 0.12,
        particleDrag: 0.05,
        colors: _confettiColors,
      ),
    );
  }

  Widget _buildBody(BuildContext context) {
    final centerOffset = MediaQuery.of(context).size.height * 0.22;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildGradientHeader(centerOffset),
          _buildFeaturesList(),
          _buildBottomSection(),
        ],
      ),
    );
  }

  Widget _buildGradientHeader(double centerOffset) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.gradientTopStart, AppColors.gradientTopEnd],
          stops: [0.0, 0.7],
        ),
      ),
      child: Column(
        children: [
          const TopBar(),
          SizedBox(height: 8 + (centerOffset * _anim.headerOffset.value)),
          _buildWalletIcon(),
          const SizedBox(height: 12),
          _buildBrandText(),
          const SizedBox(height: 28),
        ],
      ),
    );
  }

  Widget _buildWalletIcon() {
    return Opacity(
      opacity: _anim.walletOpacity.value,
      child: Transform.scale(
        scale: _anim.walletScale.value,
        child: Image.asset('assets/wallet.png', width: 100, height: 100),
      ),
    );
  }

  Widget _buildBrandText() {
    return Opacity(
      opacity: _anim.textOpacity.value,
      child: Transform.translate(
        offset: Offset(0, _anim.textSlideY.value),
        child: Column(
          children: [
            Text('blinkit', style: AppTextStyles.brandName),
            const SizedBox(height: 2),
            Text('MONEY', style: AppTextStyles.brandTitle),
          ],
        ),
      ),
    );
  }

  Widget _buildSlideIn({
    required Animation<double> opacity,
    required Animation<double> slideY,
    required Widget child,
  }) {
    return Opacity(
      opacity: opacity.value,
      child: Transform.translate(
        offset: Offset(0, slideY.value),
        child: child,
      ),
    );
  }

  Widget _buildFeaturesList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          const SizedBox(height: 16),
          _buildSlideIn(
            opacity: _anim.cardOpacities[0],
            slideY: _anim.cardSlideYs[0],
            child: const FeatureCard(
              iconAsset: 'assets/step1.png',
              title: 'Single tap payments',
              description:
                  'Enjoy seamless payments without the wait for OTPs',
            ),
          ),
          const SizedBox(height: 10),
          _buildSlideIn(
            opacity: _anim.cardOpacities[1],
            slideY: _anim.cardSlideYs[1],
            child: const FeatureCard(
              iconAsset: 'assets/step2.png',
              title: 'Zero failures',
              description:
                  'Zero payment failures ensure you never miss an order',
            ),
          ),
          const SizedBox(height: 10),
          _buildSlideIn(
            opacity: _anim.cardOpacities[2],
            slideY: _anim.cardSlideYs[2],
            child: const FeatureCard(
              iconAsset: 'assets/step3.png',
              title: 'Real-time refunds',
              description:
                  'No need to wait for refunds. Blinkit Money refunds are instant!',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          _buildSlideIn(
            opacity: _anim.buttonOpacity,
            slideY: _anim.buttonSlideY,
            child: const AddMoneyButton(),
          ),
          const SizedBox(height: 16),
          _buildSlideIn(
            opacity: _anim.giftOpacity,
            slideY: _anim.giftSlideY,
            child: const GiftCardRow(),
          ),
          const SizedBox(height: 28),
          _buildSlideIn(
            opacity: _anim.taglineOpacity,
            slideY: _anim.taglineSlideY,
            child: const BottomTagline(),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
