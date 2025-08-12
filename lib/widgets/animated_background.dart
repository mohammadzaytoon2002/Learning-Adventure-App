import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/constants/app_colors.dart';

class AnimatedBackground extends StatelessWidget {
  const AnimatedBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.backgroundGradient,
      ),
      child: Stack(
        children: [
          // Floating shapes
          ...List.generate(15, (index) => _buildFloatingShape(index)),
        ],
      ),
    );
  }

  Widget _buildFloatingShape(int index) {
    final shapes = ['⭐', '🌟', '✨', '🎈', '🌈', '🦋', '🌸', '🌺', '🎀', '🍀'];
    final shape = shapes[index % shapes.length];
    
    final left = (index * 73.5) % 100; // Pseudo-random positioning
    final top = (index * 47.3) % 100;
    final duration = 3 + (index % 4);

    return Positioned(
      left: left,
      top: top,
      child: Text(
        shape,
        style: TextStyle(
          fontSize: 20 + (index % 3) * 8.0,
          color: Colors.white.withOpacity(0.6),
        ),
      ).animate(onPlay: (controller) => controller.repeat(reverse: true))
        .moveY(
          begin: 0,
          end: -20 - (index % 3) * 10,
          duration: (duration * 1000).ms,
          curve: Curves.easeInOut,
        )
        .fadeIn(duration: 1000.ms)
        .then(delay: (index * 200).ms)
        .scale(
          begin: const Offset(0.8, 0.8),
          end: const Offset(1.2, 1.2),
          duration: (duration * 500).ms,
        ),
    );
  }
}