// main.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:google_fonts/google_fonts.dart';

// --- Core services and constants ---

// Define the AppColors class with your colors
class AppColors {
  static const Color primary = Color(0xFF6C63FF);
  static const Color textSecondary = Color(0xFF757575);
  static const Color success = Color(0xFF4CAF50);
  static const Color shadowLight = Color(0x33000000);
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6C63FF), Color(0xFF8B85FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

// Define the AppSizes class with your sizes
class AppSizes {
  static const double paddingXS = 4.0;
  static const double paddingS = 8.0;
  static const double paddingM = 16.0;
  static const double paddingL = 24.0;
  static const double fontXS = 10.0;
  static const double fontM = 14.0;
  static const double fontL = 18.0;
  static const double fontXL = 24.0;
  static const double fontXXL = 48.0;
  static const double radiusM = 12.0;
  static const double radiusL = 20.0;
  static const double iconL = 24.0;
}

// --- Models ---

// A simple model to represent an alphabet item
class AlphabetItem {
  final String letter;
  final String emoji;
  final String word;

  AlphabetItem({required this.letter, required this.emoji, required this.word});
}

// A class to manage module progress
class ModuleProgress {
  final String moduleName;
  final RxSet<String> completedItems = <String>{}.obs;
  final int totalItems;

  ModuleProgress({required this.moduleName, required this.totalItems});

  double get completionPercentage {
    if (totalItems == 0) return 0.0;
    return (completedItems.length / totalItems) * 100;
  }

  bool isItemCompleted(String item) => completedItems.contains(item);

  void markItemCompleted(String item) {
    if (isItemCompleted(item)) return;
    completedItems.add(item);
  }
}

// --- Services ---

// A mock service for playing sounds
class SoundService extends GetxService {
  Future<void> playLetterSound(String letter) async {
    // In a real app, you would play the sound here.
    // For now, we'll just print to the console.
    debugPrint('Playing sound for letter: $letter');
  }

  Future<void> playWordSound(String word) async {
    // In a real app, you would play the sound here.
    // For now, we'll just print to the console.
    debugPrint('Playing sound for word: $word');
  }
}

// A mock service for storing data
class StorageService extends GetxService {
  final List<AlphabetItem> _alphabetItems = [
    AlphabetItem(letter: 'أ', emoji: '🍎', word: 'أرنب'),
    AlphabetItem(letter: 'ب', emoji: '🦆', word: 'بطة'),
    AlphabetItem(letter: 'ت', emoji: '👑', word: 'تاج'),
    AlphabetItem(letter: 'ث', emoji: '🐂', word: 'ثور'),
    AlphabetItem(letter: 'ج', emoji: '🐪', word: 'جمل'),
    AlphabetItem(letter: 'ح', emoji: '🐴', word: 'حصان'),
    AlphabetItem(letter: 'خ', emoji: '🍞', word: 'خبز'),
    AlphabetItem(letter: 'د', emoji: '🐔', word: 'دجاجة'),
    AlphabetItem(letter: 'ذ', emoji: '🌽', word: 'ذرة'),
    AlphabetItem(letter: 'ر', emoji: '🌹', word: 'وردة'),
    AlphabetItem(letter: 'ز', emoji: '🦒', word: 'زرافة'),
    AlphabetItem(letter: 'س', emoji: '🐟', word: 'سمكة'),
    AlphabetItem(letter: 'ش', emoji: '🌞', word: 'شمس'),
    AlphabetItem(letter: 'ص', emoji: '🦅', word: 'صقر'),
    AlphabetItem(letter: 'ض', emoji: '🐸', word: 'ضفدع'),
    AlphabetItem(letter: 'ط', emoji: '🐦', word: 'طير'),
    AlphabetItem(letter: 'ظ', emoji: '☂️', word: 'مظلة'),
    AlphabetItem(letter: 'ع', emoji: '🍇', word: 'عنب'),
    AlphabetItem(letter: 'غ', emoji: '🐒', word: 'غزال'),
    AlphabetItem(letter: 'ف', emoji: '🐘', word: 'فيل'),
    AlphabetItem(letter: 'ق', emoji: '🐈', word: 'قطة'),
    AlphabetItem(letter: 'ك', emoji: '🐕', word: 'كلب'),
    AlphabetItem(letter: 'ل', emoji: '🍋', word: 'ليمون'),
    AlphabetItem(letter: 'م', emoji: '🍌', word: 'موز'),
    AlphabetItem(letter: 'ن', emoji: '⭐', word: 'نجمة'),
    AlphabetItem(
        letter: 'ه',
        emoji: '🐈',
        word: 'هدهد'), // Note: this is a fun example, could be "هرم" (pyramid)
    AlphabetItem(letter: 'و', emoji: '🪻', word: 'ورقة'),
    AlphabetItem(letter: 'ي', emoji: '👋', word: 'يد'),
  ];

  List<AlphabetItem> getAllAlphabetItems() {
    return _alphabetItems;
  }
}

// A mock for the AnimatedBackground widget
class AnimatedBackground extends StatelessWidget {
  const AnimatedBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withOpacity(0.1),
            AppColors.primary.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
    );
  }
}

// --- Controller ---
class AppController extends GetxController {
  // Define the private services as final fields
  late final SoundService _soundService;
  late final StorageService _storageService;

  // Track progress for each module
  final Map<String, ModuleProgress> _moduleProgress = {
    'alphabet': ModuleProgress(
      moduleName: 'alphabet',
      totalItems: Get.find<StorageService>().getAllAlphabetItems().length,
    ),
  };

  @override
  void onInit() {
    super.onInit();
    // Initialize the services by getting them from the GetX dependency manager
    _soundService = Get.find<SoundService>();
    _storageService = Get.find<StorageService>();
  }

  ModuleProgress? getModuleProgress(String moduleName) {
    return _moduleProgress[moduleName];
  }

  Future<void> markItemCompleted(String moduleName, String item) async {
    final progress = _moduleProgress[moduleName];
    if (progress != null) {
      // Use the markItemCompleted method of the ModuleProgress model
      progress.markItemCompleted(item);
    }
  }

  void navigateBack() {
    // In a real app, this would handle complex navigation state
    // For this example, we'll just print a message
    debugPrint('Navigating back...');
  }
}

// --- AlphabetScreen (corrected) ---
class AlphabetScreen extends StatelessWidget {
  const AlphabetScreen({super.key});

  // A helper function to build the letter cards
  Widget _buildLetterCard(dynamic item, bool isCompleted, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isCompleted
                ? [AppColors.success, AppColors.success.withOpacity(0.7)]
                : [Colors.white, Colors.grey.shade50],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(AppSizes.radiusL),
          boxShadow: [
            BoxShadow(
              color: isCompleted
                  ? AppColors.success.withOpacity(0.3)
                  : AppColors.shadowLight,
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(
            color: isCompleted
                ? AppColors.success.withOpacity(0.5)
                : AppColors.primary.withOpacity(0.3),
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
                    color: AppColors.success,
                    size: 16,
                  ),
                ),
              ),

            // Content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Emoji
                  Text(
                    item.emoji,
                    style: const TextStyle(fontSize: 32),
                  )
                      .animate(
                          onPlay: (controller) =>
                              controller.repeat(reverse: true))
                      .scale(
                        begin: const Offset(1.0, 1.0),
                        end: const Offset(1.1, 1.1),
                        duration: 2000.ms,
                      ),

                  const SizedBox(height: AppSizes.paddingS),

                  // Letter
                  Text(
                    item.letter,
                    style: GoogleFonts.comicNeue(
                      fontSize: AppSizes.fontXXL,
                      fontWeight: FontWeight.bold,
                      color: isCompleted ? Colors.white : AppColors.primary,
                    ),
                  ),

                  const SizedBox(height: AppSizes.paddingXS),

                  // Word
                  Text(
                    item.word,
                    style: GoogleFonts.comicNeue(
                      fontSize: AppSizes.fontM,
                      color: isCompleted
                          ? Colors.white.withOpacity(0.9)
                          : AppColors.textSecondary,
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
            duration: 2000.ms,
            color: Colors.white.withOpacity(0.3),
          ),
    );
  }

  void _onLetterTap(AppController appController, dynamic item) async {
    // Play sound
    await appController._soundService.playLetterSound(item.letter);
    await appController._soundService.playWordSound(item.word);

    // Mark as completed
    await appController.markItemCompleted('alphabet', item.letter);

    // Show celebration
    Get.snackbar(
      '🎉 أحسنت!',
      'لقد تعلمت حرف ${item.letter} - ${item.word}',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.success.withOpacity(0.9),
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
        gradient: AppColors.primaryGradient,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: const Center(
        child: Text(
          '🐻',
          style: TextStyle(fontSize: 35),
        ),
      ),
    )
        .animate(onPlay: (controller) => controller.repeat(reverse: true))
        .moveY(begin: 0, end: -10, duration: 2500.ms, curve: Curves.easeInOut);
  }

  @override
  Widget build(BuildContext context) {
    // Find the controller instance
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
                            color: AppColors.primary,
                            size: AppSizes.iconL,
                          ),
                        ),
                      ).animate().scale(delay: 200.ms, duration: 300.ms),

                      const Spacer(),

                      // Title
                      Column(
                        children: [
                          Text(
                            '📚 الحروف الأبجدية 📚',
                            style: GoogleFonts.comicNeue(
                              fontSize: AppSizes.fontXL,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            'تعلم الحروف العربية',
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

                      // Progress indicator
                      Obx(() {
                        final progress =
                            appController.getModuleProgress('alphabet');
                        final percentage =
                            progress?.completionPercentage ?? 0.0;

                        return Container(
                          padding: const EdgeInsets.all(AppSizes.paddingS),
                          decoration: BoxDecoration(
                            color: AppColors.success.withOpacity(0.1),
                            borderRadius:
                                BorderRadius.circular(AppSizes.radiusM),
                            border: Border.all(
                              color: AppColors.success.withOpacity(0.3),
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                '${percentage.toInt()}%',
                                style: GoogleFonts.comicNeue(
                                  fontSize: AppSizes.fontM,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.success,
                                ),
                              ),
                              Text(
                                'مكتمل',
                                style: GoogleFonts.comicNeue(
                                  fontSize: AppSizes.fontXS,
                                  color: AppColors.success,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).animate().scale(delay: 400.ms, duration: 300.ms),
                    ],
                  ),
                ),

                // Letters grid
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSizes.paddingM),
                    child: Obx(() {
                      final alphabetItems =
                          appController._storageService.getAllAlphabetItems();

                      return AnimationLimiter(
                        child: GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            childAspectRatio: 1.0,
                            crossAxisSpacing: AppSizes.paddingM,
                            mainAxisSpacing: AppSizes.paddingM,
                          ),
                          itemCount: alphabetItems.length,
                          itemBuilder: (context, index) {
                            final item = alphabetItems[index];
                            final progress =
                                appController.getModuleProgress('alphabet');
                            final isCompleted =
                                progress?.isItemCompleted(item.letter) ?? false;

                            return AnimationConfiguration.staggeredGrid(
                              position: index,
                              duration: const Duration(milliseconds: 600),
                              columnCount: 3,
                              child: ScaleAnimation(
                                child: FadeInAnimation(
                                  child: _buildLetterCard(
                                    item,
                                    isCompleted,
                                    () => _onLetterTap(appController, item),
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
            child: _buildFloatingCharacter().animate().scale(
                delay: 800.ms, duration: 500.ms, curve: Curves.bounceOut),
          ),
        ],
      ),
    );
  }
}

// Main entry point for the application
void main() {
  // Put the services into the dependency manager
  Get.put(SoundService());
  Get.put(StorageService());

  // Put the controller into the dependency manager
  Get.put(AppController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Alphabet App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const AlphabetScreen(),
    );
  }
}
