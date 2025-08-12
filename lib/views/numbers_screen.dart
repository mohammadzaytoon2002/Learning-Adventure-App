import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/constants/app_colors.dart';
import '../controllers/app_controller.dart';
import '../widgets/animated_background.dart';

class NumbersScreen extends StatelessWidget {
  const NumbersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appController = Get.find<AppController>();

    return Scaffold(
      body: Stack(
        children: [
          // Animated background
          const AnimatedBackground(),
          
          // Main content
          SafeArea(
            child: Column(
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.all(AppSizes.paddingM),
                  child: Row(
                    children: [
                      // Back button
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
                            color: AppColors.numbersColor,
                            size: AppSizes.iconL,
                          ),
                        ),
                      ).animate()
                        .scale(delay: 200.ms, duration: 300.ms),
                      
                      const Spacer(),
                      
                      // Title
                      Column(
                        children: [
                          Text(
                            '🔢 الأرقام 🔢',
                            style: GoogleFonts.comicNeue(
                              fontSize: AppSizes.fontXL,
                              fontWeight: FontWeight.bold,
                              color: AppColors.numbersColor,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            'تعلم العد والأرقام',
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
                      
                      // Progress indicator
                      Obx(() {
                        final progress = appController.getModuleProgress('numbers');
                        final percentage = progress?.completionPercentage ?? 0.0;
                        
                        return Container(
                          padding: const EdgeInsets.all(AppSizes.paddingS),
                          decoration: BoxDecoration(
                            color: AppColors.numbersColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(AppSizes.radiusM),
                            border: Border.all(
                              color: AppColors.numbersColor.withOpacity(0.3),
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                '${percentage.toInt()}%',
                                style: GoogleFonts.comicNeue(
                                  fontSize: AppSizes.fontM,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.numbersColor,
                                ),
                              ),
                              Text(
                                'مكتمل',
                                style: GoogleFonts.comicNeue(
                                  fontSize: AppSizes.fontXS,
                                  color: AppColors.numbersColor,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).animate()
                        .scale(delay: 400.ms, duration: 300.ms),
                    ],
                  ),
                ),
                
                // Numbers grid
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSizes.paddingM),
                    child: Obx(() {
                      final numberItems = appController._storageService.getAllNumberItems();
                      
                      return AnimationLimiter(
                        child: GridView.builder(
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 1.0,
                            crossAxisSpacing: AppSizes.paddingM,
                            mainAxisSpacing: AppSizes.paddingM,
                          ),
                          itemCount: numberItems.length,
                          itemBuilder: (context, index) {
                            final item = numberItems[index];
                            final progress = appController.getModuleProgress('numbers');
                            final isCompleted = progress?.isItemCompleted(item.number.toString()) ?? false;
                            
                            return AnimationConfiguration.staggeredGrid(
                              position: index,
                              duration: const Duration(milliseconds: 600),
                              columnCount: 2,
                              child: ScaleAnimation(
                                child: FadeInAnimation(
                                  child: _buildNumberCard(
                                    item,
                                    isCompleted,
                                    () => _onNumberTap(appController, item),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    }),
                  ),
                ),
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

  Widget _buildNumberCard(dynamic item, bool isCompleted, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isCompleted 
              ? [AppColors.numbersColor, AppColors.numbersColor.withOpacity(0.7)]
              : [Colors.white, Colors.blue.shade50],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(AppSizes.radiusL),
          boxShadow: [
            BoxShadow(
              color: isCompleted 
                ? AppColors.numbersColor.withOpacity(0.3)
                : AppColors.shadowLight,
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(
            color: isCompleted 
              ? AppColors.numbersColor.withOpacity(0.5)
              : AppColors.numbersColor.withOpacity(0.3),
            width: 2,
          ),
        ),
        child: Stack(
          children: [
            // Completion badge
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
                    color: AppColors.numbersColor,
                    size: 16,
                  ),
                ),
              ),
            
            // Content
            Padding(
              padding: const EdgeInsets.all(AppSizes.paddingM),
              child: Column(
                children: [
                  // Number
                  Text(
                    item.number.toString(),
                    style: GoogleFonts.comicNeue(
                      fontSize: AppSizes.fontXXXL,
                      fontWeight: FontWeight.bold,
                      color: isCompleted ? Colors.white : AppColors.numbersColor,
                    ),
                  ).animate(onPlay: (controller) => controller.repeat(reverse: true))
                    .scale(
                      begin: const Offset(1.0, 1.0),
                      end: const Offset(1.1, 1.1),
                      duration: 2000.ms,
                    ),
                  
                  const SizedBox(height: AppSizes.paddingS),
                  
                  // Word
                  Text(
                    item.word,
                    style: GoogleFonts.comicNeue(
                      fontSize: AppSizes.fontL,
                      fontWeight: FontWeight.bold,
                      color: isCompleted ? Colors.white.withOpacity(0.9) : AppColors.textPrimary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  
                  const SizedBox(height: AppSizes.paddingS),
                  
                  // Visual items
                  Expanded(
                    child: item.visualItems.isNotEmpty 
                      ? Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 4,
                          runSpacing: 4,
                          children: item.visualItems.map<Widget>((visualItem) {
                            return Text(
                              visualItem,
                              style: const TextStyle(fontSize: 20),
                            );
                          }).toList(),
                        )
                      : Container(
                          width: double.infinity,
                          height: 60,
                          decoration: BoxDecoration(
                            color: isCompleted 
                              ? Colors.white.withOpacity(0.2) 
                              : AppColors.numbersColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(AppSizes.radiusM),
                          ),
                          child: Center(
                            child: Text(
                              'صفر',
                              style: GoogleFonts.comicNeue(
                                fontSize: AppSizes.fontXL,
                                fontWeight: FontWeight.bold,
                                color: isCompleted 
                                  ? Colors.white.withOpacity(0.8) 
                                  : AppColors.numbersColor.withOpacity(0.7),
                              ),
                            ),
                          ),
                        ),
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

  void _onNumberTap(AppController appController, dynamic item) async {
    // Play counting sound
    if (item.number > 0) {
      await appController._soundService.playCountingSound(item.number);
    } else {
      await appController._soundService.playNumberSound(item.number);
    }
    
    // Mark as completed
    await appController.markItemCompleted('numbers', item.number.toString());
    
    // Show celebration with counting animation
    Get.snackbar(
      '🎉 رائع!',
      'لقد تعلمت الرقم ${item.number} - ${item.word}',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.numbersColor.withOpacity(0.9),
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
          colors: [AppColors.numbersColor, AppColors.numbersColor.withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.numbersColor.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: const Center(
        child: Text(
          '🐱',
          style: TextStyle(fontSize: 35),
        ),
      ),
    ).animate(onPlay: (controller) => controller.repeat(reverse: true))
      .moveY(begin: 0, end: -10, duration: 2500.ms, curve: Curves.easeInOut);
  }
}