import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/achievements_data.dart';
import '../core/helpers/achievements_helper.dart';
import '../controllers/app_controller.dart';
import '../widgets/animated_background.dart';
import '../widgets/achievement_card.dart';
import '../widgets/stats_card.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appController = Get.find<AppController>();

    return Scaffold(
      body: Stack(
        children: [
          const AnimatedBackground(),
          SafeArea(
            child: Column(
              children: [
                // Header
                _buildHeader(),
                
                // Overall stats
                _buildOverallStats(appController),
                
                const SizedBox(height: AppSizes.paddingL),
                
                // Achievements list
                _buildAchievementsList(appController),
              ],
            ),
          ),
          
          // Floating celebration
          _buildFloatingCelebration(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(AppSizes.paddingM),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              padding: const EdgeInsets.all(AppSizes.paddingS),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(AppSizes.radiusM),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadowLight,
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.arrow_back_ios,
                color: AppColors.accent,
                size: AppSizes.iconL,
              ),
            ),
          ).animate().scale(delay: 200.ms, duration: 300.ms),
          
          const Spacer(),
          
          Column(
            children: [
              Text(
                '🏆 الإنجازات 🏆',
                style: GoogleFonts.comicNeue(
                  fontSize: AppSizes.fontXL,
                  fontWeight: FontWeight.bold,
                  color: AppColors.accent,
                ),
              ),
              Text(
                'اكتشف إنجازاتك المذهلة',
                style: GoogleFonts.comicNeue(
                  fontSize: AppSizes.fontM,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ).animate()
            .fadeIn(delay: 300.ms, duration: 500.ms),
          
          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildOverallStats(AppController appController) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppSizes.paddingM),
      padding: const EdgeInsets.all(AppSizes.paddingL),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowLight,
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Obx(() {
        final overallProgress = appController.getOverallCompletionPercentage();
        final totalTime = appController.getTotalLearningTime();
        final completedModules = AchievementsHelper.getCompletedModulesCount(appController);
        final unlockedAchievements = AchievementsHelper.getUnlockedAchievementsCount(appController);
        
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            StatsCard(
              emoji: '📊', 
              value: '${overallProgress.toInt()}%', 
              label: 'التقدم الإجمالي',
            ),
            StatsCard(
              emoji: '⏰', 
              value: '${totalTime}د', 
              label: 'وقت التعلم',
            ),
            StatsCard(
              emoji: '✅', 
              value: '$completedModules/6', 
              label: 'الوحدات',
            ),
            StatsCard(
              emoji: '🏆', 
              value: '$unlockedAchievements/${AchievementsData.achievements.length}', 
              label: 'الإنجازات',
            ),
          ],
        );
      }),
    ).animate()
      .slideY(begin: 0.3, end: 0, delay: 400.ms, duration: 600.ms);
  }

  Widget _buildAchievementsList(AppController appController) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingM),
        child: AnimationLimiter(
          child: ListView.builder(
            itemCount: AchievementsData.achievements.length,
            itemBuilder: (context, index) {
              final achievement = AchievementsData.achievements[index];
              
              return AnimationConfiguration.staggeredList(
                position: index,
                duration: const Duration(milliseconds: 600),
                child: SlideAnimation(
                  verticalOffset: 50.0,
                  child: FadeInAnimation(
                    child: Container(
                      margin: const EdgeInsets.only(bottom: AppSizes.paddingM),
                      child: Obx(() {
                        final isUnlocked = AchievementsHelper.isAchievementUnlocked(appController, achievement);
                        return AchievementCard(
                          achievement: achievement,
                          isUnlocked: isUnlocked,
                        );
                      }),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildFloatingCelebration() {
    return Positioned(
      top: 100,
      right: 20,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: AppColors.primaryGradient,
          boxShadow: [
            BoxShadow(
              color: AppColors.accent.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: const Center(
          child: Text(
            '🎉',
            style: TextStyle(fontSize: 25),
          ),
        ),
      ).animate(onPlay: (controller) => controller.repeat(reverse: true))
        .moveY(begin: 0, end: -15, duration: 2000.ms, curve: Curves.easeInOut)
        .then()
        .rotate(duration: 3000.ms)
        .animate()
        .scale(delay: 800.ms, duration: 500.ms, curve: Curves.bounceOut),
    );
  }
}