import 'package:flutter/material.dart';

class EntranceAnimation {
  final Animation<double> walletScale;
  final Animation<double> walletOpacity;
  final Animation<double> textOpacity;
  final Animation<double> textSlideY;
  final Animation<double> headerOffset;
  final List<Animation<double>> cardOpacities;
  final List<Animation<double>> cardSlideYs;
  final Animation<double> buttonOpacity;
  final Animation<double> buttonSlideY;
  final Animation<double> giftOpacity;
  final Animation<double> giftSlideY;
  final Animation<double> taglineOpacity;
  final Animation<double> taglineSlideY;

  static const Duration totalDuration = Duration(milliseconds: 3500);
  static const double confettiTrigger = 0.17;

  EntranceAnimation(AnimationController controller)
      : walletScale = _tween(
            0.0, 1.0, controller, 0.0, 0.229, Curves.easeOutBack),
        walletOpacity = _tween(
            0.0, 1.0, controller, 0.0, 0.114, Curves.easeIn),
        textOpacity = _tween(
            0.0, 1.0, controller, 0.229, 0.371, Curves.easeIn),
        textSlideY = _tween(
            20.0, 0.0, controller, 0.229, 0.371, Curves.easeOut),
        headerOffset = _tween(
            1.0, 0.0, controller, 0.429, 0.629, Curves.easeInOut),
        cardOpacities = List.generate(3, (i) {
          final start = 0.543 + (i * 0.057);
          return _tween(
              0.0, 1.0, controller, start, start + 0.171, Curves.easeIn);
        }),
        cardSlideYs = List.generate(3, (i) {
          final start = 0.543 + (i * 0.057);
          return _tween(
              40.0, 0.0, controller, start, start + 0.171, Curves.easeOut);
        }),
        buttonOpacity = _tween(
            0.0, 1.0, controller, 0.743, 0.886, Curves.easeIn),
        buttonSlideY = _tween(
            40.0, 0.0, controller, 0.743, 0.886, Curves.easeOut),
        giftOpacity = _tween(
            0.0, 1.0, controller, 0.800, 0.914, Curves.easeIn),
        giftSlideY = _tween(
            40.0, 0.0, controller, 0.800, 0.914, Curves.easeOut),
        taglineOpacity = _tween(
            0.0, 1.0, controller, 0.857, 0.971, Curves.easeIn),
        taglineSlideY = _tween(
            40.0, 0.0, controller, 0.857, 0.971, Curves.easeOut);

  static Animation<double> _tween(
    double begin,
    double end,
    AnimationController controller,
    double intervalBegin,
    double intervalEnd,
    Curve curve,
  ) {
    return Tween<double>(begin: begin, end: end).animate(
      CurvedAnimation(
        parent: controller,
        curve: Interval(intervalBegin, intervalEnd, curve: curve),
      ),
    );
  }
}
