
import 'dart:async';
import 'package:flutter/material.dart';

class MovingDots extends StatefulWidget {
  const MovingDots({super.key});

  @override
  State<MovingDots> createState() => _MovingDotsState();
}

class _MovingDotsState extends State<MovingDots>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  int activeDot = 0;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    animateDots();
  }

  Future<void> animateDots() async {
    while (mounted) {
      // من الأولى للتالتة
      for (int i = 0; i < 3; i++) {
        if (!mounted) return;

        setState(() {
          activeDot = i;
        });

        await controller.forward(from: 0);
        await controller.reverse();
      }

      // الرجوع من التالتة للأولى
      for (int i = 1; i >= 0; i--) {
        if (!mounted) return;

        setState(() {
          activeDot = i;
        });

        await controller.forward(from: 0);
        await controller.reverse();
      }
    }
  }

  Widget dot(int index) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        double scale = activeDot == index
            ? 1 + (controller.value * 0.12)
            : 1;

        return Transform.scale(
          scale: scale,
          child: child,
        );
      },
      child: Container(
        width: 6,
        height: 6,
        decoration: BoxDecoration(
          color: Colors.white70, // استبدليها بلون التيكست عندك
          shape: BoxShape.circle,
        ),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        dot(0),
        const SizedBox(width: 5),
        dot(1),
        const SizedBox(width: 5),
        dot(2),
      ],
    );
  }
}
