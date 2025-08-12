import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/constants/app_colors.dart';
import '../controllers/app_controller.dart';
import '../routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Initialize app controller
    final appController = Get.find<AppController>();
    
    // Initialize services
    await appController.initializeApp();
    
    // Wait for splash animation
    await Future.delayed(const Duration(seconds: 3));
    
    // Navigate to home
    Get.offAllNamed(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: Stack(
          children: [
            // Animated background elements
            ...List.generate(20, (index) => _buildFloatingElement(index)),
            
            // Main content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo animation
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: AppColors.primaryGradient,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.3),
                          blurRadius: 30,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Text(
                        '🌟',
                        style: TextStyle(fontSize: 80),
                      ),
                    ),
                  ).animate()
                    .scale(
                      duration: 1000.ms,
                      curve: Curves.elasticOut,
                    )
                    .then()
                    .rotate(
                      duration: 2000.ms,
                      curve: Curves.easeInOut,
                    ),
                  
                  const SizedBox(height: AppSizes.paddingXL),
                  
                  // App title
                  Text(
                    'مغامرة التعلم',
                    style: GoogleFonts.comicNeue(
                      fontSize: AppSizes.fontXXXL,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          color: AppColors.primary.withOpacity(0.5),
                          offset: const Offset(2, 2),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                  ).animate()
                    .fadeIn(delay: 500.ms, duration: 800.ms)
                    .slideY(begin: 0.3, end: 0),
                  
                  const SizedBox(height: AppSizes.paddingM),
                  
                  // Subtitle
                  Text(
                    'Learning Adventure',
                    style: GoogleFonts.comicNeue(
                      fontSize: AppSizes.fontXL,
                      color: Colors.white.withOpacity(0.9),
                      fontWeight: FontWeight.w600,
                    ),
                  ).animate()
                    .fadeIn(delay: 800.ms, duration: 600.ms)
                    .slideY(begin: 0.2, end: 0),
                  
                  const SizedBox(height: AppSizes.paddingXL),
                  
                  // Loading indicator
                  Container(
                    width: 200,
                    height: 6,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(3),
                      child: LinearProgressIndicator(
                        backgroundColor: Colors.transparent,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Colors.white,
                        ),
                      ).animate()
                        .scaleX(
                          duration: 2500.ms,
                          curve: Curves.easeInOut,
                        ),
                    ),
                  ).animate()
                    .fadeIn(delay: 1200.ms, duration: 400.ms),
                  
                  const SizedBox(height: AppSizes.paddingL),
                  
                  // Loading text
                  Text(
                    'جاري التحضير للمرح...',
                    style: GoogleFonts.comicNeue(
                      fontSize: AppSizes.fontL,
                      color: Colors.white.withOpacity(0.8),
                      fontWeight: FontWeight.w500,
                    ),
                  ).animate()
                    .fadeIn(delay: 1500.ms, duration: 500.ms)
                    .then()
                    .shimmer(
                      duration: 2000.ms,
                      color: Colors.white.withOpacity(0.5),
                    ),
                ],
              ),
            ),
            
            // Characters floating around
            Positioned(
              top: 100,
              left: 50,
              child: _buildFloatingCharacter('🐻', 0),
            ),
            Positioned(
              top: 200,
              right: 60,
              child: _buildFloatingCharacter('🐱', 1000),
            ),
            Positioned(
              bottom: 150,
              left: 80,
              child: _buildFloatingCharacter('🐰', 1500),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingElement(int index) {
    final emojis = ['⭐', '🌟', '✨', '🎈', '🌈', '🦋', '🌸', '🌺', '🎀', '🍀'];
    final emoji = emojis[index % emojis.length];
    
    final left = (index * 73.5) % 100;
    final top = (index * 47.3) % 100;
    final duration = 3000 + (index % 4) * 1000;

    return Positioned(
      left: left,
      top: top,
      child: Text(
        emoji,
        style: TextStyle(
          fontSize: 20 + (index % 3) * 8.0,
          color: Colors.white.withOpacity(0.4),
        ),
      ).animate(onPlay: (controller) => controller.repeat(reverse: true))
        .moveY(
          begin: 0,
          end: -20 - (index % 3) * 10,
          duration: duration.ms,
          curve: Curves.easeInOut,
        )
        .fadeIn(duration: 1000.ms)
        .then(delay: (index * 200).ms)
        .scale(
          begin: const Offset(0.8, 0.8),
          end: const Offset(1.2, 1.2),
          duration: (duration ~/ 2).ms,
        ),
    );
  }

  Widget _buildFloatingCharacter(String character, int delay) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(0.2),
        border: Border.all(
          color: Colors.white.withOpacity(0.3),
          width: 2,
        ),
      ),
      child: Center(
        child: Text(
          character,
          style: const TextStyle(fontSize: 30),
        ),
      ),
    ).animate()
      .scale(delay: delay.ms, duration: 800.ms, curve: Curves.bounceOut)
      .then()
      .animate(onPlay: (controller) => controller.repeat(reverse: true))
      .moveY(
        begin: 0,
        end: -15,
        duration: 2500.ms,
        curve: Curves.easeInOut,
      );
  }
}