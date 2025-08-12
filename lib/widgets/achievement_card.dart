import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/constants/app_colors.dart';

class AchievementCard extends StatelessWidget {
  final Map<String, dynamic> achievement;
  final bool isUnlocked;

  const AchievementCard({
    super.key,
    required this.achievement,
    required this.isUnlocked,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.paddingL),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isUnlocked
            ? [achievement['color'], achievement['color'].withOpacity(0.7)]
            : [Colors.grey.shade200, Colors.grey.shade100],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
        boxShadow: [
          BoxShadow(
            color: isUnlocked 
              ? achievement['color'].withOpacity(0.3)
              : AppColors.shadowLight,
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
        border: isUnlocked 
          ? Border.all(color: Colors.white.withOpacity(0.5), width: 2)
          : null,
      ),
      child: Row(
        children: [
          // Achievement icon
          _buildAchievementIcon(),
          
          const SizedBox(width: AppSizes.paddingM),
          
          // Achievement details
          Expanded(
            child: _buildAchievementDetails(),
          ),
        ],
      ),
    ).animate()
      .slideX(
        begin: isUnlocked ? 0 : 0.3,
        end: 0,
        duration: 400.ms,
      )
      .fadeIn(duration: 300.ms);
  }

  Widget _buildAchievementIcon() {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: isUnlocked 
          ? Colors.white.withOpacity(0.2)
          : Colors.grey.withOpacity(0.3),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          isUnlocked ? achievement['emoji'] : '🔒',
          style: TextStyle(
            fontSize: 30,
            color: isUnlocked ? null : Colors.grey.shade400,
          ),
        ),
      ),
    ).animate(
      effects: isUnlocked 
        ? [
            const ScaleEffect(
              begin: Offset(1.0, 1.0),
              end: Offset(1.1, 1.1),
              duration: Duration(milliseconds: 2000),
            ),
          ]
        : [],
    );
  }

  Widget _buildAchievementDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          achievement['title'],
          style: GoogleFonts.comicNeue(
            fontSize: AppSizes.fontL,
            fontWeight: FontWeight.bold,
            color: isUnlocked ? Colors.white : Colors.grey.shade600,
          ),
        ),
        
        const SizedBox(height: AppSizes.paddingXS),
        
        Text(
          achievement['description'],
          style: GoogleFonts.comicNeue(
            fontSize: AppSizes.fontM,
            color: isUnlocked ? Colors.white.withOpacity(0.9) : Colors.grey.shade500,
          ),
        ),
        
        const SizedBox(height: AppSizes.paddingS),
        
        // Progress or status
        _buildStatusBadge(),
      ],
    );
  }

  Widget _buildStatusBadge() {
    if (isUnlocked) {
      return Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.paddingS,
          vertical: AppSizes.paddingXS,
        ),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(AppSizes.radiusS),
        ),
        child: Text(
          '✅ تم الحصول عليه',
          style: GoogleFonts.comicNeue(
            fontSize: AppSizes.fontS,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      );
    } else {
      return Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.paddingS,
          vertical: AppSizes.paddingXS,
        ),
        decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.2),
          borderRadius: BorderRadius.circular(AppSizes.radiusS),
          border: Border.all(color: Colors.grey.withOpacity(0.3)),
        ),
        child: Text(
          '🔒 لم يتم فتحه بعد',
          style: GoogleFonts.comicNeue(
            fontSize: AppSizes.fontS,
            color: Colors.grey.shade600,
          ),
        ),
      );
    }
  }
}