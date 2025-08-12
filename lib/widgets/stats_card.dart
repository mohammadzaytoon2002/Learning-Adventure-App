import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/constants/app_colors.dart';

class StatsCard extends StatelessWidget {
  final String emoji;
  final String value;
  final String label;

  const StatsCard({
    super.key,
    required this.emoji,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          emoji,
          style: const TextStyle(fontSize: 30),
        ).animate(onPlay: (controller) => controller.repeat(reverse: true))
          .scale(
            begin: const Offset(1.0, 1.0),
            end: const Offset(1.2, 1.2),
            duration: 2000.ms,
          ),
        
        const SizedBox(height: AppSizes.paddingS),
        
        Text(
          value,
          style: GoogleFonts.comicNeue(
            fontSize: AppSizes.fontXL,
            fontWeight: FontWeight.bold,
            color: AppColors.accent,
          ),
        ),
        
        Text(
          label,
          style: GoogleFonts.comicNeue(
            fontSize: AppSizes.fontS,
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}