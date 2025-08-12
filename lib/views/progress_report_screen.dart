import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/constants/app_colors.dart';
import '../controllers/app_controller.dart';
import '../widgets/animated_background.dart';

class ProgressReportScreen extends StatelessWidget {
  const ProgressReportScreen({super.key});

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
                
                // Report content
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(AppSizes.paddingM),
                    child: Column(
                      children: [
                        _buildOverallProgressCard(appController),
                        const SizedBox(height: AppSizes.paddingL),
                        _buildModulesProgressCard(appController),
                        const SizedBox(height: AppSizes.paddingL),
                        _buildTimeAnalyticsCard(appController),
                        const SizedBox(height: AppSizes.paddingL),
                        _buildRecommendationsCard(appController),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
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
                color: AppColors.info,
                size: AppSizes.iconL,
              ),
            ),
          ).animate().scale(delay: 200.ms, duration: 300.ms),
          
          const Spacer(),
          
          Column(
            children: [
              Text(
                '📊 تقرير التقدم 📊',
                style: GoogleFonts.comicNeue(
                  fontSize: AppSizes.fontXL,
                  fontWeight: FontWeight.bold,
                  color: AppColors.info,
                ),
              ),
              Text(
                'تتبع رحلة التعلم',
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

  Widget _buildOverallProgressCard(AppController appController) {
    return Container(
      width: double.infinity,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '📈 التقدم الإجمالي',
            style: GoogleFonts.comicNeue(
              fontSize: AppSizes.fontL,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: AppSizes.paddingM),
          
          Obx(() {
            final overallProgress = appController.getOverallCompletionPercentage();
            
            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'النسبة المكتملة',
                      style: GoogleFonts.comicNeue(
                        fontSize: AppSizes.fontM,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    Text(
                      '${overallProgress.toStringAsFixed(1)}%',
                      style: GoogleFonts.comicNeue(
                        fontSize: AppSizes.fontL,
                        fontWeight: FontWeight.bold,
                        color: AppColors.success,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSizes.paddingS),
                
                LinearProgressIndicator(
                  value: overallProgress / 100,
                  backgroundColor: Colors.grey.shade200,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.success),
                  minHeight: 8,
                ).animate()
                  .scaleX(delay: 500.ms, duration: 1000.ms),
              ],
            );
          }),
        ],
      ),
    ).animate()
      .slideY(begin: 0.3, end: 0, delay: 400.ms, duration: 600.ms);
  }

  Widget _buildModulesProgressCard(AppController appController) {
    final modules = [
      {'id': 'alphabet', 'name': 'الحروف', 'emoji': '📚', 'color': AppColors.primary},
      {'id': 'numbers', 'name': 'الأرقام', 'emoji': '🔢', 'color': AppColors.numbersColor},
      {'id': 'shapes', 'name': 'الأشكال', 'emoji': '🔶', 'color': AppColors.shapesColor},
      {'id': 'colors', 'name': 'الألوان', 'emoji': '🌈', 'color': AppColors.colorsColor},
      {'id': 'music', 'name': 'الموسيقى', 'emoji': '🎵', 'color': AppColors.musicColor},
      {'id': 'games', 'name': 'الألعاب', 'emoji': '🎮', 'color': AppColors.gamesColor},
    ];

    return Container(
      width: double.infinity,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '📚 تقدم الوحدات',
            style: GoogleFonts.comicNeue(
              fontSize: AppSizes.fontL,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: AppSizes.paddingM),
          
          ...modules.map((module) {
            return Obx(() {
              final progress = appController.getModuleProgress(module['id'] as String);
              final percentage = progress?.completionPercentage ?? 0.0;
              
              return Container(
                margin: const EdgeInsets.only(bottom: AppSizes.paddingM),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          module['emoji'] as String,
                          style: const TextStyle(fontSize: 24),
                        ),
                        const SizedBox(width: AppSizes.paddingS),
                        Expanded(
                          child: Text(
                            module['name'] as String,
                            style: GoogleFonts.comicNeue(
                              fontSize: AppSizes.fontM,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        Text(
                          '${percentage.toStringAsFixed(0)}%',
                          style: GoogleFonts.comicNeue(
                            fontSize: AppSizes.fontM,
                            fontWeight: FontWeight.bold,
                            color: module['color'] as Color,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSizes.paddingXS),
                    
                    LinearProgressIndicator(
                      value: percentage / 100,
                      backgroundColor: Colors.grey.shade200,
                      valueColor: AlwaysStoppedAnimation<Color>(module['color'] as Color),
                      minHeight: 6,
                    ),
                  ],
                ),
              );
            });
          }).toList(),
        ],
      ),
    ).animate()
      .slideY(begin: 0.3, end: 0, delay: 600.ms, duration: 600.ms);
  }

  Widget _buildTimeAnalyticsCard(AppController appController) {
    return Container(
      width: double.infinity,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '⏰ تحليل الوقت',
            style: GoogleFonts.comicNeue(
              fontSize: AppSizes.fontL,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: AppSizes.paddingM),
          
          Obx(() {
            final totalTime = appController.getTotalLearningTime();
            final averageSessionTime = totalTime > 0 ? totalTime / 7 : 0; // Assuming 7 sessions
            
            return Column(
              children: [
                _buildTimeRow('⏱️ إجمالي وقت التعلم', '${totalTime} دقيقة'),
                _buildTimeRow('📊 متوسط الجلسة', '${averageSessionTime.toStringAsFixed(1)} دقيقة'),
                _buildTimeRow('🎯 الهدف اليومي', '15 دقيقة'),
              ],
            );
          }),
        ],
      ),
    ).animate()
      .slideY(begin: 0.3, end: 0, delay: 800.ms, duration: 600.ms);
  }

  Widget _buildTimeRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSizes.paddingS),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.comicNeue(
              fontSize: AppSizes.fontM,
              color: AppColors.textSecondary,
            ),
          ),
          Text(
            value,
            style: GoogleFonts.comicNeue(
              fontSize: AppSizes.fontM,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendationsCard(AppController appController) {
    return Container(
      width: double.infinity,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '💡 توصيات للتحسين',
            style: GoogleFonts.comicNeue(
              fontSize: AppSizes.fontL,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: AppSizes.paddingM),
          
          Obx(() {
            final recommendations = _generateRecommendations(appController);
            
            return Column(
              children: recommendations.map((recommendation) {
                return Container(
                  margin: const EdgeInsets.only(bottom: AppSizes.paddingS),
                  padding: const EdgeInsets.all(AppSizes.paddingM),
                  decoration: BoxDecoration(
                    color: recommendation['color'].withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppSizes.radiusM),
                    border: Border.all(
                      color: recommendation['color'].withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        recommendation['emoji'],
                        style: const TextStyle(fontSize: 20),
                      ),
                      const SizedBox(width: AppSizes.paddingS),
                      Expanded(
                        child: Text(
                          recommendation['text'],
                          style: GoogleFonts.comicNeue(
                            fontSize: AppSizes.fontM,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            );
          }),
        ],
      ),
    ).animate()
      .slideY(begin: 0.3, end: 0, delay: 1000.ms, duration: 600.ms);
  }

  List<Map<String, dynamic>> _generateRecommendations(AppController appController) {
    final recommendations = <Map<String, dynamic>>[];
    
    final overallProgress = appController.getOverallCompletionPercentage();
    final totalTime = appController.getTotalLearningTime();
    
    if (overallProgress < 25) {
      recommendations.add({
        'emoji': '🌱',
        'text': 'استمر في التعلم! أنت في بداية رحلة رائعة.',
        'color': AppColors.success,
      });
    } else if (overallProgress < 50) {
      recommendations.add({
        'emoji': '💪',
        'text': 'تقدم ممتاز! حاول قضاء المزيد من الوقت يومياً.',
        'color': AppColors.info,
      });
    } else if (overallProgress < 75) {
      recommendations.add({
        'emoji': '🚀',
        'text': 'أداء رائع! أنت في منتصف الطريق للإتقان.',
        'color': AppColors.warning,
      });
    } else {
      recommendations.add({
        'emoji': '⭐',
        'text': 'مذهل! أنت قريب جداً من إكمال جميع الوحدات.',
        'color': AppColors.accent,
      });
    }
    
    if (totalTime < 30) {
      recommendations.add({
        'emoji': '⏰',
        'text': 'حاول قضاء 15-20 دقيقة يومياً للحصول على أفضل النتائج.',
        'color': AppColors.info,
      });
    }
    
    return recommendations;
  }
}