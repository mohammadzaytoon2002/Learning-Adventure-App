// main.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app_controller.dart';
import 'app_routes.dart';
import 'app_constants.dart';
import 'sound_service.dart';
import 'home_screen.dart';

void main() {
  // Initialize GetX and register services
  Get.put(SoundService());
  Get.put(AppController());
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Learning App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      initialRoute: AppRoutes.home,
      getPages: [
        GetPage(name: AppRoutes.home, page: () => const HomeScreen()),
        GetPage(name: AppRoutes.achievements, page: () => const PlaceholderScreen(title: 'Achievements')),
        GetPage(name: AppRoutes.parentZone, page: () => const PlaceholderScreen(title: 'Parent Zone')),
        GetPage(name: AppRoutes.alphabet, page: () => const PlaceholderScreen(title: 'Alphabet Module')),
        GetPage(name: AppRoutes.numbers, page: () => const PlaceholderScreen(title: 'Numbers Module')),
        GetPage(name: AppRoutes.shapes, page: () => const PlaceholderScreen(title: 'Shapes Module')),
        GetPage(name: AppRoutes.colors, page: () => const PlaceholderScreen(title: 'Colors Module')),
        GetPage(name: AppRoutes.music, page: () => const PlaceholderScreen(title: 'Music Module')),
        GetPage(name: AppRoutes.games, page: () => const PlaceholderScreen(title: 'Games Module')),
      ],
    );
  }
}

// A simple placeholder screen for navigation.
class PlaceholderScreen extends StatelessWidget {
  final String title;
  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Text('You are in the $title screen!'),
      ),
    );
  }
}

// home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_constants.dart';
import 'app_controller.dart';
import 'app_routes.dart';
import 'animated_background.dart';
import 'learning_module_card.dart';
import 'floating_action_bubble.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get.find() retrieves the already registered AppController instance.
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
                // Header with welcome message
                Container(
                  padding: const EdgeInsets.all(AppSizes.paddingM),
                  child: Row(
                    children: [
                      // Welcome section
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '🌟 أهلاً وسهلاً',
                              style: GoogleFonts.comicNeue(
                                fontSize: AppSizes.fontXXL,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ).animate()
                              .fadeIn(delay: 300.ms, duration: 600.ms)
                              .slideX(begin: -0.3, end: 0),
                            
                            Text(
                              'اختر وحدة تعليمية للبدء!',
                              style: GoogleFonts.comicNeue(
                                fontSize: AppSizes.fontM,
                                color: AppColors.textSecondary,
                              ),
                            ).animate()
                              .fadeIn(delay: 500.ms, duration: 600.ms)
                              .slideX(begin: -0.2, end: 0),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Learning modules grid
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingM),
                    child: AnimationLimiter(
                      child: GridView.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.8,
                          crossAxisSpacing: AppSizes.paddingM,
                          mainAxisSpacing: AppSizes.paddingM,
                        ),
                        itemCount: _learningModules.length,
                        itemBuilder: (context, index) {
                          final module = _learningModules[index];
                          
                          return AnimationConfiguration.staggeredGrid(
                            position: index,
                            duration: const Duration(milliseconds: 600),
                            columnCount: 2,
                            child: ScaleAnimation(
                              child: FadeInAnimation(
                                child: GetBuilder<AppController>(
                                  // The new AppController uses GetBuilder instead of Obx
                                  // because it uses the update() method to notify listeners.
                                  builder: (controller) {
                                    final progress = controller.getModuleProgress(module['id'])?.completionPercentage ?? 0.0;
                                    
                                    return LearningModuleCard(
                                      title: module['title'],
                                      subtitle: module['subtitle'],
                                      icon: module['icon'],
                                      color: module['color'],
                                      progress: progress,
                                      onTap: () {
                                        controller.playWelcomeSound(); // Using a different sound method
                                        Get.toNamed(module['route']);
                                      },
                                    );
                                  },
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                
                // Bottom navigation area
                Container(
                  padding: const EdgeInsets.all(AppSizes.paddingM),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Progress overview
                      GetBuilder<AppController>(
                        builder: (controller) {
                          final overallProgress = controller.getOverallCompletionPercentage();
                          
                          return FloatingActionBubble(
                            icon: Icons.analytics,
                            label: 'التقدم: ${overallProgress.toInt()}%',
                            color: AppColors.info,
                            onTap: () {
                              controller.playWelcomeSound(); // Using a different sound method
                              Get.toNamed(AppRoutes.achievements);
                            },
                          );
                        },
                      ),
                      
                      // Parent zone
                      FloatingActionBubble(
                        icon: Icons.family_restroom,
                        label: 'منطقة الوالدين',
                        color: AppColors.textSecondary,
                        onTap: () {
                          Get.toNamed(AppRoutes.parentZone);
                        },
                      ),
                    ],
                  ),
                ).animate()
                  .slideY(begin: 1, end: 0, delay: 1000.ms, duration: 600.ms),
              ],
            ),
          ),
          
          // Floating characters
          Positioned(
            top: 150,
            right: 20,
            child: _buildFloatingCharacter('�', 0)
              .animate()
              .scale(delay: 1200.ms, duration: 600.ms, curve: Curves.bounceOut),
          ),
          Positioned(
            bottom: 200,
            left: 30,
            child: _buildFloatingCharacter('🐱', 1000)
              .animate()
              .scale(delay: 1400.ms, duration: 600.ms, curve: Curves.bounceOut),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingCharacter(String character, int delay) {
    return Container(
      width: 60,
      height: 60,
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
      child: Center(
        child: Text(
          character,
          style: const TextStyle(fontSize: 30),
        ),
      ),
    ).animate(onPlay: (controller) => controller.repeat(reverse: true))
      .moveY(
        begin: 0,
        end: -10,
        duration: (2500 + delay).ms,
        curve: Curves.easeInOut,
      );
  }

  static final List<Map<String, dynamic>> _learningModules = [
    {
      'id': 'alphabet',
      'title': 'الحروف',
      'subtitle': 'تعلم الأبجدية العربية',
      'icon': '📚',
      'color': AppColors.primary,
      'route': AppRoutes.alphabet,
    },
    {
      'id': 'numbers',
      'title': 'الأرقام',
      'subtitle': 'تعلم العد والحساب',
      'icon': '🔢',
      'color': AppColors.numbersColor,
      'route': AppRoutes.numbers,
    },
    {
      'id': 'shapes',
      'title': 'الأشكال',
      'subtitle': 'اكتشف الأشكال الهندسية',
      'icon': '🔶',
      'color': AppColors.shapesColor,
      'route': AppRoutes.shapes,
    },
    {
      'id': 'colors',
      'title': 'الألوان',
      'subtitle': 'عالم الألوان المبهج',
      'icon': '🌈',
      'color': AppColors.colorsColor,
      'route': AppRoutes.colors,
    },
    {
      'id': 'music',
      'title': 'الموسيقى',
      'subtitle': 'اصنع الألحان الجميلة',
      'icon': '🎵',
      'color': AppColors.musicColor,
      'route': AppRoutes.music,
    },
    {
      'id': 'games',
      'title': 'الألعاب',
      'subtitle': 'ألعاب تعليمية ممتعة',
      'icon': '🎮',
      'color': AppColors.gamesColor,
      'route': AppRoutes.games,
    },
  ];
}

// app_controller.dart (from your previous immersive)
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'app_constants.dart';
import 'sound_service.dart';

/// This controller manages global application state and logic.
/// It uses the GetX library for state management.
class AppController extends GetxController {
  final _soundService = Get.find<SoundService>();
  
  final Map<String, ModuleProgress> _moduleProgress = {
    AppStrings.colors: ModuleProgress(),
    AppStrings.alphabet: ModuleProgress(),
  };

  Future<void> playWelcomeSound() async {
    await _soundService.playSound('welcome.mp3');
    print(AppStrings.welcomeMessage);
  }

  Future<void> playColorSound(String colorName) async {
    await _soundService.playColorSound(colorName);
  }
  
  void navigateBack() {
    Get.back();
  }
  
  Future<void> markItemCompleted(String moduleName, String itemName) async {
    _moduleProgress[moduleName]?.completeItem(itemName);
    update();
  }
  
  ModuleProgress? getModuleProgress(String moduleName) {
    return _moduleProgress[moduleName];
  }

  double getOverallCompletionPercentage() {
    return 65.0; // Placeholder value
  }
}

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
    final totalItems = 12.0;
    final completedCount = _completedItems.length;
    return (completedCount / totalItems) * 100;
  }
}

// sound_service.dart
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class SoundService extends GetxService {
  Future<void> playSound(String fileName) async {
    print('Playing sound: $fileName');
  }
  
  Future<void> playColorSound(String colorName) async {
    print('Playing sound for color: $colorName');
  }
}

// app_constants.dart
import 'package:flutter/material.dart';

class AppSizes {
  static const double paddingM = 16.0;
  static const double fontXXL = 32.0;
  static const double fontM = 16.0;
  static const double iconL = 24.0;
  static const double radiusM = 12.0;
}

class AppColors {
  static const Color primary = Colors.blue;
  static const Color textSecondary = Colors.grey;
  static const Color success = Colors.green;
  static const Color info = Colors.cyan;
  static const Color numbersColor = Colors.orange;
  static const Color shapesColor = Colors.purple;
  static const Color colorsColor = Colors.pink;
  static const Color musicColor = Colors.teal;
  static const Color gamesColor = Colors.indigo;

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Colors.blue, Colors.lightBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

class AppStrings {
  static const String welcomeMessage = 'أهلاً وسهلاً في مغامرة التعلم!';
  static const String colors = 'الألوان';
  static const String alphabet = 'الحروف الأبجدية';
}

// app_routes.dart
class AppRoutes {
  static const String home = '/';
  static const String achievements = '/achievements';
  static const String parentZone = '/parentZone';
  static const String alphabet = '/alphabet';
  static const String numbers = '/numbers';
  static const String shapes = '/shapes';
  static const String colors = '/colors';
  static const String music = '/music';
  static const String games = '/games';
}

// animated_background.dart
import 'package:flutter/material.dart';

class AnimatedBackground extends StatelessWidget {
  const AnimatedBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
    );
  }
}

// learning_module_card.dart
import 'package:flutter/material.dart';

class LearningModuleCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String icon;
  final Color color;
  final double progress;
  final VoidCallback onTap;

  const LearningModuleCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.progress,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text(icon, style: const TextStyle(fontSize: 48)),
              Text(title),
              Text(subtitle),
              LinearProgressIndicator(value: progress / 100),
            ],
          ),
        ),
      ),
    );
  }
}

// floating_action_bubble.dart
import 'package:flutter/material.dart';

class FloatingActionBubble extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const FloatingActionBubble({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Chip(
        avatar: CircleAvatar(child: Icon(icon, size: 16, color: Colors.white)),
        label: Text(label),
        backgroundColor: color.withOpacity(0.2),
      ),
    );
  }
}
�