import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/constants/app_colors.dart';
import '../controllers/app_controller.dart';
import '../widgets/animated_background.dart';

class MusicScreen extends StatelessWidget {
  const MusicScreen({super.key});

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
                Container(
                  padding: const EdgeInsets.all(AppSizes.paddingM),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          appController.navigateBack();
                          Get.back();
                        },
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
                            color: AppColors.musicColor,
                            size: AppSizes.iconL,
                          ),
                        ),
                      ).animate().scale(delay: 200.ms, duration: 300.ms),
                      
                      const Spacer(),
                      
                      Column(
                        children: [
                          Text(
                            '🎵 عالم الموسيقى 🎵',
                            style: GoogleFonts.comicNeue(
                              fontSize: AppSizes.fontXL,
                              fontWeight: FontWeight.bold,
                              color: AppColors.musicColor,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            'اصنع الألحان الجميلة',
                            style: GoogleFonts.comicNeue(
                              fontSize: AppSizes.fontM,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ).animate()
                        .fadeIn(delay: 300.ms, duration: 500.ms)
                        .slideY(begin: -0.3, end: 0),
                      
                      const Spacer(),
                      
                      Obx(() {
                        final progress = appController.getModuleProgress('music');
                        final percentage = progress?.completionPercentage ?? 0.0;
                        
                        return Container(
                          padding: const EdgeInsets.all(AppSizes.paddingS),
                          decoration: BoxDecoration(
                            color: AppColors.musicColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(AppSizes.radiusM),
                            border: Border.all(
                              color: AppColors.musicColor.withOpacity(0.3),
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                '${percentage.toInt()}%',
                                style: GoogleFonts.comicNeue(
                                  fontSize: AppSizes.fontM,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.musicColor,
                                ),
                              ),
                              Text(
                                'مكتمل',
                                style: GoogleFonts.comicNeue(
                                  fontSize: AppSizes.fontXS,
                                  color: AppColors.musicColor,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).animate().scale(delay: 400.ms, duration: 300.ms),
                    ],
                  ),
                ),
                
                // Piano keyboard
                Container(
                  margin: const EdgeInsets.all(AppSizes.paddingM),
                  height: 150,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(AppSizes.radiusL),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.shadowMedium,
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(AppSizes.radiusL),
                    child: Row(
                      children: List.generate(7, (index) {
                        final isWhiteKey = ![1, 3, 6].contains(index);
                        final notes = ['دو', 'ري', 'مي', 'فا', 'صول', 'لا', 'سي'];
                        
                        return Expanded(
                          child: GestureDetector(
                            onTap: () => _playNote(appController, notes[index], index),
                            child: Container(
                              margin: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                color: isWhiteKey ? Colors.white : Colors.grey.shade800,
                                borderRadius: BorderRadius.circular(AppSizes.radiusS),
                                border: Border.all(
                                  color: AppColors.musicColor.withOpacity(0.3),
                                ),
                              ),
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Icon(
                                      Icons.music_note,
                                      color: isWhiteKey ? AppColors.musicColor : Colors.white,
                                      size: AppSizes.iconM,
                                    ),
                                    const SizedBox(height: AppSizes.paddingXS),
                                    Text(
                                      notes[index],
                                      style: GoogleFonts.comicNeue(
                                        fontSize: AppSizes.fontS,
                                        fontWeight: FontWeight.bold,
                                        color: isWhiteKey ? AppColors.textPrimary : Colors.white,
                                      ),
                                    ),
                                    const SizedBox(height: AppSizes.paddingS),
                                  ],
                                ),
                              ),
                            ).animate(onPlay: (controller) => controller.repeat(reverse: true))
                              .shimmer(
                                duration: (3000 + index * 500).ms,
                                color: AppColors.musicColor.withOpacity(0.3),
                              ),
                          ),
                        );
                      }),
                    ),
                  ),
                ).animate()
                  .slideY(begin: 0.5, end: 0, delay: 500.ms, duration: 600.ms),
                
                // Musical instruments
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSizes.paddingM),
                    child: AnimationLimiter(
                      child: GridView.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 1.0,
                          crossAxisSpacing: AppSizes.paddingM,
                          mainAxisSpacing: AppSizes.paddingM,
                        ),
                        itemCount: _instruments.length,
                        itemBuilder: (context, index) {
                          final instrument = _instruments[index];
                          
                          return AnimationConfiguration.staggeredGrid(
                            position: index,
                            duration: const Duration(milliseconds: 600),
                            columnCount: 3,
                            child: ScaleAnimation(
                              child: FadeInAnimation(
                                child: Obx(() {
                                  final progress = appController.getModuleProgress('music');
                                  final isCompleted = progress?.isItemCompleted(instrument['name']) ?? false;
                                  
                                  return _buildInstrumentCard(
                                    instrument,
                                    isCompleted,
                                    () => _onInstrumentTap(appController, instrument),
                                  );
                                }),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                
                // Music controls
                Container(
                  margin: const EdgeInsets.all(AppSizes.paddingM),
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
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildMusicButton(
                        Icons.play_arrow,
                        'تشغيل',
                        AppColors.success,
                        () => appController._soundService.playBackgroundMusic(),
                      ),
                      _buildMusicButton(
                        Icons.pause,
                        'إيقاف',
                        AppColors.warning,
                        () => appController._soundService.pauseBackgroundMusic(),
                      ),
                      _buildMusicButton(
                        Icons.stop,
                        'توقف',
                        AppColors.error,
                        () => appController._soundService.stopBackgroundMusic(),
                      ),
                    ],
                  ),
                ).animate()
                  .slideY(begin: 1, end: 0, delay: 1000.ms, duration: 600.ms),
              ],
            ),
          ),
          
          // Floating character
          Positioned(
            bottom: AppSizes.paddingL,
            right: AppSizes.paddingL,
            child: _buildFloatingCharacter()
              .animate()
              .scale(delay: 800.ms, duration: 500.ms, curve: Curves.bounceOut),
          ),
        ],
      ),
    );
  }

  Widget _buildInstrumentCard(Map<String, dynamic> instrument, bool isCompleted, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isCompleted 
              ? [AppColors.musicColor, AppColors.musicColor.withOpacity(0.7)]
              : [Colors.white, Colors.purple.shade50],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(AppSizes.radiusL),
          boxShadow: [
            BoxShadow(
              color: isCompleted 
                ? AppColors.musicColor.withOpacity(0.3)
                : AppColors.shadowLight,
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(
            color: isCompleted 
              ? AppColors.musicColor.withOpacity(0.5)
              : AppColors.musicColor.withOpacity(0.3),
            width: 2,
          ),
        ),
        child: Stack(
          children: [
            if (isCompleted)
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check,
                    color: AppColors.musicColor,
                    size: 16,
                  ),
                ),
              ),
            
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Instrument emoji
                  Text(
                    instrument['emoji'],
                    style: const TextStyle(fontSize: 40),
                  ).animate(onPlay: (controller) => controller.repeat(reverse: true))
                    .scale(
                      begin: const Offset(1.0, 1.0),
                      end: const Offset(1.15, 1.15),
                      duration: 2000.ms,
                    )
                    .then()
                    .rotate(
                      begin: -0.1,
                      end: 0.1,
                      duration: 1000.ms,
                    ),
                  
                  const SizedBox(height: AppSizes.paddingS),
                  
                  // Instrument name
                  Text(
                    instrument['name'],
                    style: GoogleFonts.comicNeue(
                      fontSize: AppSizes.fontM,
                      fontWeight: FontWeight.bold,
                      color: isCompleted ? Colors.white : AppColors.textPrimary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ).animate()
        .scale(
          begin: const Offset(0.8, 0.8),
          duration: 400.ms,
          curve: Curves.elasticOut,
        )
        .then()
        .shimmer(
          duration: 2000.ms,
          color: Colors.white.withOpacity(0.3),
        ),
    );
  }

  Widget _buildMusicButton(IconData icon, String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSizes.paddingM),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(color: color.withOpacity(0.3)),
            ),
            child: Icon(
              icon,
              color: color,
              size: AppSizes.iconL,
            ),
          ),
          const SizedBox(height: AppSizes.paddingXS),
          Text(
            label,
            style: GoogleFonts.comicNeue(
              fontSize: AppSizes.fontS,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ).animate(onPlay: (controller) => controller.repeat(reverse: true))
        .scale(
          begin: const Offset(1.0, 1.0),
          end: const Offset(1.05, 1.05),
          duration: 2000.ms,
        ),
    );
  }

  void _playNote(AppController appController, String note, int index) async {
    await appController._soundService.playNoteSound(note);
    
    // Visual feedback
    Get.snackbar(
      '🎵 جميل!',
      'عزفت نوتة $note',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.musicColor.withOpacity(0.9),
      colorText: Colors.white,
      duration: const Duration(seconds: 1),
      margin: const EdgeInsets.all(AppSizes.paddingM),
      borderRadius: AppSizes.radiusM,
    );
  }

  void _onInstrumentTap(AppController appController, Map<String, dynamic> instrument) async {
    // Play instrument sound
    await appController._soundService.playInstrumentSound(instrument['name']);
    
    // Mark as completed
    await appController.markItemCompleted('music', instrument['name']);
    
    // Show celebration
    Get.snackbar(
      '🎉 رائع!',
      'لقد تعلمت آلة ${instrument['name']}',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.musicColor.withOpacity(0.9),
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
      margin: const EdgeInsets.all(AppSizes.paddingM),
      borderRadius: AppSizes.radiusM,
    );
  }

  Widget _buildFloatingCharacter() {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [AppColors.musicColor, AppColors.musicColor.withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.musicColor.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: const Center(
        child: Text(
          '🎶',
          style: TextStyle(fontSize: 35),
        ),
      ),
    ).animate(onPlay: (controller) => controller.repeat(reverse: true))
      .moveY(begin: 0, end: -10, duration: 2500.ms, curve: Curves.easeInOut)
      .then()
      .rotate(begin: -0.1, end: 0.1, duration: 1500.ms);
  }

  static final List<Map<String, dynamic>> _instruments = [
    {'name': 'بيانو', 'emoji': '🎹'},
    {'name': 'جيتار', 'emoji': '🎸'},
    {'name': 'كمان', 'emoji': '🎻'},
    {'name': 'طبل', 'emoji': '🥁'},
    {'name': 'بوق', 'emoji': '🎺'},
    {'name': 'ساكسفون', 'emoji': '🎷'},
    {'name': 'فلوت', 'emoji': '🪈'},
    {'name': 'هارمونيكا', 'emoji': '🎧'},
    {'name': 'جرس', 'emoji': '🔔'},
  ];
}