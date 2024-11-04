import 'package:flutter/material.dart';

class UserImageAnimationManager {
  late AnimationController controller;
  late Animation<double> scaleAnimation;
  late Animation<double> rotationAnimation;

  UserImageAnimationManager(TickerProvider vsync) {
    controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: vsync,
    );

    scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.0, end: 1.3),
        weight: 1,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.3, end: 0.9),
        weight: 1,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.9, end: 1.0),
        weight: 1,
      ),
    ]).animate(CurvedAnimation(
      parent: controller,
      curve: Curves.easeInOut,
    ));

    rotationAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0, end: 0.2),
        weight: 1,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.2, end: -0.2),
        weight: 2,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: -0.2, end: 0.2),
        weight: 2,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.2, end: 0),
        weight: 1,
      ),
    ]).animate(CurvedAnimation(
      parent: controller,
      curve: Curves.easeInOut,
    ));
  }

  void dispose() {
    controller.dispose();
  }

  void triggerAnimation() {
    controller
      ..reset()
      ..forward();
  }
}
