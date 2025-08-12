import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:learning_adventure/core/services/sound_service.dart';

import '../core/constants/app_colors.dart';
import '../controllers/app_controller.dart';
import '../widgets/animated_background.dart';

class ColorsScreen extends StatelessWidget {
  const ColorsScreen({super.key});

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
                            borderRadius:
                                BorderRadius.circular(AppSizes.radiusM),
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
                            color: AppColors.colorsColor,
                            size: AppSizes.iconL,
                          ),
                        ),
                      ).animate().scale(delay: 200.ms, duration: 300.ms),
                      const Spacer(),
                      Column(
                        children: [
                          Text(
                            '🌈 عالم الألوان 🌈',
                            style: GoogleFonts.comicNeue(
                              fontSize: AppSizes.fontXL,
                              fontWeight: FontWeight.bold,
                              color: AppColors.colorsColor,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            'اكتشف الألوان الجميلة',
                            style: GoogleFonts.comicNeue(
                              fontSize: AppSizes.fontM,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      )
                          .animate()
                          .fadeIn(delay: 300.ms, duration: 500.ms)
                          .slideY(begin: -0.3, end: 0),
                      const Spacer(),
                      Obx(() {
                        final progress =
                            appController.getModuleProgress('colors');
                        final percentage =
                            progress?.completionPercentage ?? 0.0;

                        return Container(
                          padding: const EdgeInsets.all(AppSizes.paddingS),
                          decoration: BoxDecoration(
                            color: AppColors.colorsColor.withOpacity(0.1),
                            borderRadius:
                                BorderRadius.circular(AppSizes.radiusM),
                            border: Border.all(
                              color: AppColors.colorsColor.withOpacity(0.3),
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                '${percentage.toInt()}%',
                                style: GoogleFonts.comicNeue(
                                  fontSize: AppSizes.fontM,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.colorsColor,
                                ),
                              ),
                              Text(
                                'مكتمل',
                                style: GoogleFonts.comicNeue(
                                  fontSize: AppSizes.fontXS,
                                  color: AppColors.colorsColor,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).animate().scale(delay: 400.ms, duration: 300.ms),
                    ],
                  ),
                ),

                // Colors grid
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSizes.paddingM),
                    child: AnimationLimiter(
                      child: GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 0.9,
                          crossAxisSpacing: AppSizes.paddingM,
                          mainAxisSpacing: AppSizes.paddingM,
                        ),
                        itemCount: _colorItems.length,
                        itemBuilder: (context, index) {
                          final item = _colorItems[index];

                          return AnimationConfiguration.staggeredGrid(
                            position: index,
                            duration: const Duration(milliseconds: 600),
                            columnCount: 3,
                            child: ScaleAnimation(
                              child: FadeInAnimation(
                                child: Obx(() {
                                  final progress =
                                      appController.getModuleProgress('colors');
                                  final isCompleted =
                                      progress?.isItemCompleted(item['name']) ??
                                          false;

                                  return _buildColorCard(
                                    item,
                                    isCompleted,
                                    () => _onColorTap(appController, item),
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

                // Color mixing section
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
                  child: Column(
                    children: [
                      Text(
                        '🎨 خلط الألوان',
                        style: GoogleFonts.comicNeue(
                          fontSize: AppSizes.fontL,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: AppSizes.paddingM),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildColorMixDemo(
                              '🔴', '🟡', '🟠', 'أحمر + أصفر = برتقالي'),
                          _buildColorMixDemo(
                              '🔵', '🟡', '🟢', 'أزرق + أصفر = أخضر'),
                          _buildColorMixDemo(
                              '🔴', '🔵', '🟣', 'أحمر + أزرق = بنفسجي'),
                        ],
                      ),
                    ],
                  ),
                )
                    .animate()
                    .slideY(begin: 1, end: 0, delay: 1000.ms, duration: 600.ms),
              ],
            ),
          ),

          // Floating character
          Positioned(
            bottom: AppSizes.paddingL,
            right: AppSizes.paddingL,
            child: _buildFloatingCharacter().animate().scale(
                delay: 800.ms, duration: 500.ms, curve: Curves.bounceOut),
          ),
        ],
      ),
    );
  }

  Widget _buildColorCard(
      Map<String, dynamic> item, bool isCompleted, VoidCallback onTap) {
    final color = item['color'] as Color;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              color,
              color.withOpacity(0.8),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(AppSizes.radiusL),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
          border:
              isCompleted ? Border.all(color: Colors.white, width: 3) : null,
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
                    color: AppColors.success,
                    size: 16,
                  ),
                ),
              ),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Color circle
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.3),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                    ),
                    child: Center(
                      child: Text(
                        item['emoji'],
                        style: const TextStyle(fontSize: 30),
                      ),
                    ),
                  )
                      .animate(
                          onPlay: (controller) =>
                              controller.repeat(reverse: true))
                      .scale(
                        begin: const Offset(1.0, 1.0),
                        end: const Offset(1.15, 1.15),
                        duration: 2000.ms,
                      ),

                  const SizedBox(height: AppSizes.paddingS),

                  // Color name
                  Text(
                    item['name'],
                    style: GoogleFonts.comicNeue(
                      fontSize: AppSizes.fontL,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          color: Colors.black.withOpacity(0.3),
                          offset: const Offset(1, 1),
                          blurRadius: 2,
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: AppSizes.paddingXS),

                  // English name
                  Text(
                    item['englishName'],
                    style: GoogleFonts.comicNeue(
                      fontSize: AppSizes.fontS,
                      color: Colors.white.withOpacity(0.9),
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      )
          .animate()
          .scale(
            begin: const Offset(0.8, 0.8),
            duration: 400.ms,
            curve: Curves.elasticOut,
          )
          .then()
          .shimmer(
            duration: 2500.ms,
            color: Colors.white.withOpacity(0.4),
          ),
    );
  }

  Widget _buildColorMixDemo(
      String color1, String color2, String result, String description) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(color1, style: const TextStyle(fontSize: 20)),
            const Text(' + '),
            Text(color2, style: const TextStyle(fontSize: 20)),
            const Text(' = '),
            Text(result, style: const TextStyle(fontSize: 20)),
          ],
        ),
        const SizedBox(height: AppSizes.paddingXS),
        Text(
          description,
          style: GoogleFonts.comicNeue(
            fontSize: AppSizes.fontXS,
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  void _onColorTap(
      AppController appController, Map<String, dynamic> item) async {
    // Play color sound
    await appController._soundService.playColorSound(item['name']);

    // Mark as completed
    await appController.markItemCompleted('colors', item['name']);

    // Show celebration
    Get.snackbar(
      '🎉 ممتاز!',
      'لقد تعلمت اللون ${item['name']}',
      snackPosition: SnackPosition.TOP,
      backgroundColor: (item['color'] as Color).withOpacity(0.9),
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
          colors: [
            AppColors.colorsColor,
            AppColors.colorsColor.withOpacity(0.8)
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.colorsColor.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: const Center(
        child: Text(
          '🦋',
          style: TextStyle(fontSize: 35),
        ),
      ),
    )
        .animate(onPlay: (controller) => controller.repeat(reverse: true))
        .moveY(begin: 0, end: -10, duration: 2500.ms, curve: Curves.easeInOut);
  }

  static final List<Map<String, dynamic>> _colorItems = [
    {
      'name': 'أحمر',
      'englishName': 'Red',
      'color': const Color(0xFFE53E3E),
      'emoji': '🔴',
    },
    {
      'name': 'أزرق',
      'englishName': 'Blue',
      'color': const Color(0xFF3182CE),
      'emoji': '🔵',
    },
    {
      'name': 'أصفر',
      'englishName': 'Yellow',
      'color': const Color(0xFFD69E2E),
      'emoji': '🟡',
    },
    {
      'name': 'أخضر',
      'englishName': 'Green',
      'color': const Color(0xFF38A169),
      'emoji': '🟢',
    },
    {
      'name': 'برتقالي',
      'englishName': 'Orange',
      'color': const Color(0xFFDD6B20),
      'emoji': '🟠',
    },
    {
      'name': 'بنفسجي',
      'englishName': 'Purple',
      'color': const Color(0xFF805AD5),
      'emoji': '🟣',
    },
    {
      'name': 'وردي',
      'englishName': 'Pink',
      'color': const Color(0xFFD53F8C),
      'emoji': '🌸',
    },
    {
      'name': 'بني',
      'englishName': 'Brown',
      'color': const Color(0xFF8B4513),
      'emoji': '🤎',
    },
    {
      'name': 'أسود',
      'englishName': 'Black',
      'color': const Color(0xFF2D3748),
      'emoji': '⚫',
    },
    {
      'name': 'أبيض',
      'englishName': 'White',
      'color': const Color(0xFFF7FAFC),
      'emoji': '⚪',
    },
    {
      'name': 'رمادي',
      'englishName': 'Gray',
      'color': const Color(0xFF718096),
      'emoji': '⚫',
    },
    {
      'name': 'ذهبي',
      'englishName': 'Gold',
      'color': const Color(0xFFD4AF37),
      'emoji': '🟨',
    },
  ];
}

// This is a placeholder for your existing AppSizes constant.
class AppSizes {
  static const double paddingM = 16.0;
  static const double paddingL = 24.0;
  static const double paddingS = 8.0;
  static const double paddingXS = 4.0;
  static const double iconL = 32.0;
  static const double fontL = 20.0;
  static const double fontM = 16.0;
  static const double fontS = 14.0;
  static const double fontXS = 12.0;
  static const double fontXL = 28.0;
  static const double radiusM = 12.0;
  static const double radiusL = 20.0;
}

// Placeholder classes to make the example runnable
class ModuleProgress {
  final Map<String, bool> _completedItems = {};

  void completeItem(String itemName) {
    _completedItems[itemName] = true;
  }

  bool isItemCompleted(String itemName) {
    return _completedItems[itemName] ?? false;
  }

  double get completionPercentage {
    if (_completedItems.isEmpty) return 0.0;
    // For a real app, you would have a total item count.
    // We'll use a mock total count for this example.
    final totalItems = 12.0;
    final completedCount = _completedItems.length;
    return (completedCount / totalItems) * 100;
  }
}

class AppController extends GetxController {
  // We use Get.find() here to get an instance of the SoundService
  // We make it private with the underscore, as it's an internal detail
  final _soundService = Get.find<SoundService>();

  // Use a map to store progress for different modules
  final Map<String, ModuleProgress> _moduleProgress = {
    'colors': ModuleProgress(),
  };

  // Provide a public method for other screens to interact with the SoundService.
  // The screen doesn't need to know about the service itself, just that it can play a sound.
  Future<void> playColorSound(String colorName) async {
    await _soundService.playColorSound(colorName);
  }

  // Public methods to handle navigation and progress
  void navigateBack() {
    // Implement navigation logic here
    print('Navigating back...');
  }

  // Method to mark a specific item as completed
  Future<void> markItemCompleted(String moduleName, String itemName) async {
    _moduleProgress[moduleName]?.completeItem(itemName);
    update(); // Notifying GetX to update the UI
  }

  // Getter to provide progress information
  ModuleProgress? getModuleProgress(String moduleName) {
    return _moduleProgress[moduleName];
  }
}
