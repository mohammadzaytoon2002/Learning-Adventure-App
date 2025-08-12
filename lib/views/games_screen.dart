import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:learning_adventure/core/services/sound_service.dart';

import '../core/constants/app_colors.dart';
import '../controllers/app_controller.dart';
import '../widgets/animated_background.dart';

class GamesScreen extends StatelessWidget {
  const GamesScreen({super.key});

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
                            color: AppColors.gamesColor,
                            size: AppSizes.iconL,
                          ),
                        ),
                      ).animate().scale(delay: 200.ms, duration: 300.ms),
                      
                      const Spacer(),
                      
                      Column(
                        children: [
                          Text(
                            '🎮 الألعاب التعليمية 🎮',
                            style: GoogleFonts.comicNeue(
                              fontSize: AppSizes.fontXL,
                              fontWeight: FontWeight.bold,
                              color: AppColors.gamesColor,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            'تعلم واستمتع باللعب',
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
                        final progress = appController.getModuleProgress('games');
                        final percentage = progress?.completionPercentage ?? 0.0;
                        
                        return Container(
                          padding: const EdgeInsets.all(AppSizes.paddingS),
                          decoration: BoxDecoration(
                            color: AppColors.gamesColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(AppSizes.radiusM),
                            border: Border.all(
                              color: AppColors.gamesColor.withOpacity(0.3),
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                '${percentage.toInt()}%',
                                style: GoogleFonts.comicNeue(
                                  fontSize: AppSizes.fontM,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.gamesColor,
                                ),
                              ),
                              Text(
                                'مكتمل',
                                style: GoogleFonts.comicNeue(
                                  fontSize: AppSizes.fontXS,
                                  color: AppColors.gamesColor,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).animate().scale(delay: 400.ms, duration: 300.ms),
                    ],
                  ),
                ),
                
                // Games grid
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSizes.paddingM),
                    child: AnimationLimiter(
                      child: GridView.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 1.1,
                          crossAxisSpacing: AppSizes.paddingM,
                          mainAxisSpacing: AppSizes.paddingM,
                        ),
                        itemCount: _games.length,
                        itemBuilder: (context, index) {
                          final game = _games[index];
                          
                          return AnimationConfiguration.staggeredGrid(
                            position: index,
                            duration: const Duration(milliseconds: 600),
                            columnCount: 2,
                            child: ScaleAnimation(
                              child: FadeInAnimation(
                                child: Obx(() {
                                  final progress = appController.getModuleProgress('games');
                                  final isCompleted = progress?.isItemCompleted(game['name']) ?? false;
                                  
                                  return _buildGameCard(
                                    game,
                                    isCompleted,
                                    () => _onGameTap(appController, game),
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
                
                // Game stats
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
                      _buildStatItem('🏆', 'الألعاب المكتملة', '0'),
                      _buildStatItem('⭐', 'النجوم المحصلة', '0'),
                      _buildStatItem('🎯', 'أعلى نتيجة', '0'),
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

  Widget _buildGameCard(Map<String, dynamic> game, bool isCompleted, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isCompleted 
              ? [AppColors.gamesColor, AppColors.gamesColor.withOpacity(0.7)]
              : [Colors.white, game['color'].withOpacity(0.1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(AppSizes.radiusL),
          boxShadow: [
            BoxShadow(
              color: isCompleted 
                ? AppColors.gamesColor.withOpacity(0.3)
                : AppColors.shadowLight,
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(
            color: isCompleted 
              ? AppColors.gamesColor.withOpacity(0.5)
              : game['color'].withOpacity(0.3),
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
                    color: AppColors.gamesColor,
                    size: 16,
                  ),
                ),
              ),
            
            // Difficulty indicator
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingXS,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: _getDifficultyColor(game['difficulty']).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppSizes.radiusS),
                  border: Border.all(
                    color: _getDifficultyColor(game['difficulty']).withOpacity(0.3),
                  ),
                ),
                child: Text(
                  game['difficulty'],
                  style: GoogleFonts.comicNeue(
                    fontSize: AppSizes.fontXS,
                    fontWeight: FontWeight.bold,
                    color: _getDifficultyColor(game['difficulty']),
                  ),
                ),
              ),
            ),
            
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Game icon
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: isCompleted 
                        ? Colors.white.withOpacity(0.2)
                        : game['color'].withOpacity(0.1),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isCompleted 
                          ? Colors.white.withOpacity(0.3)
                          : game['color'].withOpacity(0.3),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        game['emoji'],
                        style: const TextStyle(fontSize: 30),
                      ),
                    ),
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
                  
                  // Game name
                  Text(
                    game['name'],
                    style: GoogleFonts.comicNeue(
                      fontSize: AppSizes.fontM,
                      fontWeight: FontWeight.bold,
                      color: isCompleted ? Colors.white : AppColors.textPrimary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  
                  const SizedBox(height: AppSizes.paddingXS),
                  
                  // Game description
                  Text(
                    game['description'],
                    style: GoogleFonts.comicNeue(
                      fontSize: AppSizes.fontS,
                      color: isCompleted ? Colors.white.withOpacity(0.9) : AppColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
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

  Widget _buildStatItem(String emoji, String label, String value) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          emoji,
          style: const TextStyle(fontSize: 24),
        ).animate(onPlay: (controller) => controller.repeat(reverse: true))
          .scale(
            begin: const Offset(1.0, 1.0),
            end: const Offset(1.2, 1.2),
            duration: 2000.ms,
          ),
        
        const SizedBox(height: AppSizes.paddingXS),
        
        Text(
          value,
          style: GoogleFonts.comicNeue(
            fontSize: AppSizes.fontL,
            fontWeight: FontWeight.bold,
            color: AppColors.gamesColor,
          ),
        ),
        
        Text(
          label,
          style: GoogleFonts.comicNeue(
            fontSize: AppSizes.fontXS,
            color: AppColors.textSecondary,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'سهل':
        return AppColors.success;
      case 'متوسط':
        return AppColors.warning;
      case 'صعب':
        return AppColors.error;
      default:
        return AppColors.info;
    }
  }

  void _onGameTap(AppController appController, Map<String, dynamic> game) async {
    // Play game sound
    await appController.playGameSound();
    
    // Show game start dialog
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusL),
        ),
        title: Row(
          children: [
            Text(
              game['emoji'],
              style: const TextStyle(fontSize: 30),
            ),
            const SizedBox(width: AppSizes.paddingS),
            Expanded(
              child: Text(
                game['name'],
                style: GoogleFonts.comicNeue(
                  fontWeight: FontWeight.bold,
                  color: AppColors.gamesColor,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              game['description'],
              style: GoogleFonts.comicNeue(
                fontSize: AppSizes.fontM,
              ),
            ),
            const SizedBox(height: AppSizes.paddingM),
            Container(
              padding: const EdgeInsets.all(AppSizes.paddingS),
              decoration: BoxDecoration(
                color: _getDifficultyColor(game['difficulty']).withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppSizes.radiusS),
                border: Border.all(
                  color: _getDifficultyColor(game['difficulty']).withOpacity(0.3),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.speed,
                    color: _getDifficultyColor(game['difficulty']),
                    size: AppSizes.iconS,
                  ),
                  const SizedBox(width: AppSizes.paddingXS),
                  Text(
                    'المستوى: ${game['difficulty']}',
                    style: GoogleFonts.comicNeue(
                      fontSize: AppSizes.fontS,
                      fontWeight: FontWeight.bold,
                      color: _getDifficultyColor(game['difficulty']),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'إلغاء',
              style: GoogleFonts.comicNeue(color: AppColors.textSecondary),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              _startGame(appController, game);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.gamesColor,
              foregroundColor: Colors.white,
            ),
            child: Text(
              'ابدأ اللعب',
              style: GoogleFonts.comicNeue(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  void _startGame(AppController appController, Map<String, dynamic> game) async {
    // Mark as completed
    await appController.markItemCompleted('games', game['name']);
    
    // Show game interface (simplified demo)
    Get.snackbar(
      '🎮 ${game['name']}',
      'اللعبة ستبدأ قريباً... هذا عرض تجريبي!',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.gamesColor.withOpacity(0.9),
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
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
          colors: [AppColors.gamesColor, AppColors.gamesColor.withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.gamesColor.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: const Center(
        child: Text(
          '🎯',
          style: TextStyle(fontSize: 35),
        ),
      ),
    ).animate(onPlay: (controller) => controller.repeat(reverse: true))
      .moveY(begin: 0, end: -10, duration: 2500.ms, curve: Curves.easeInOut)
      .then()
      .rotate(begin: -0.2, end: 0.2, duration: 3000.ms);
  }

  static final List<Map<String, dynamic>> _games = [
    {
      'name': 'لعبة الذاكرة',
      'description': 'اختبر ذاكرتك مع البطاقات',
      'emoji': '🧠',
      'color': AppColors.primary,
      'difficulty': 'سهل',
    },
    {
      'name': 'ترتيب الألوان',
      'description': 'رتب الألوان حسب الترتيب',
      'emoji': '🌈',
      'color': AppColors.colorsColor,
      'difficulty': 'متوسط',
    },
    {
      'name': 'لعبة الأرقام',
      'description': 'احسب واجمع الأرقام',
      'emoji': '🔢',
      'color': AppColors.numbersColor,
      'difficulty': 'متوسط',
    },
    {
      'name': 'مطابقة الأشكال',
      'description': 'اربط الأشكال المتشابهة',
      'emoji': '🔶',
      'color': AppColors.shapesColor,
      'difficulty': 'سهل',
    },
    {
      'name': 'لعبة الحروف',
      'description': 'اكتشف الحروف المخفية',
      'emoji': '🔤',
      'color': AppColors.primary,
      'difficulty': 'صعب',
    },
    {
      'name': 'البحث عن الكنز',
      'description': 'ابحث عن الكنز المخفي',
      'emoji': '🏴‍☠️',
      'color': AppColors.accent,
      'difficulty': 'صعب',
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
  static const double iconS = 16.0; // Added missing constant
  static const double fontL = 20.0;
  static const double fontM = 16.0;
  static const double fontS = 14.0;
  static const double fontXS = 12.0;
  static const double fontXL = 28.0;
  static const double radiusM = 12.0;
  static const double radiusL = 20.0;
  static const double radiusS = 8.0; // Added missing constant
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
  
  // Public method to play the game sound, so the UI doesn't need to know about the private service
  Future<void> playGameSound() async {
    await _soundService.playGameSound();
  }
  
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
