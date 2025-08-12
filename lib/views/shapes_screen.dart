import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/constants/app_colors.dart';
import '../controllers/app_controller.dart';
import '../widgets/animated_background.dart';

class ShapesScreen extends StatelessWidget {
  const ShapesScreen({super.key});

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
                            color: AppColors.shapesColor,
                            size: AppSizes.iconL,
                          ),
                        ),
                      ).animate().scale(delay: 200.ms, duration: 300.ms),
                      
                      const Spacer(),
                      
                      Column(
                        children: [
                          Text(
                            '🔶 الأشكال الهندسية 🔶',
                            style: GoogleFonts.comicNeue(
                              fontSize: AppSizes.fontXL,
                              fontWeight: FontWeight.bold,
                              color: AppColors.shapesColor,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            'تعرف على الأشكال المختلفة',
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
                        final progress = appController.getModuleProgress('shapes');
                        final percentage = progress?.completionPercentage ?? 0.0;
                        
                        return Container(
                          padding: const EdgeInsets.all(AppSizes.paddingS),
                          decoration: BoxDecoration(
                            color: AppColors.shapesColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(AppSizes.radiusM),
                            border: Border.all(
                              color: AppColors.shapesColor.withOpacity(0.3),
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                '${percentage.toInt()}%',
                                style: GoogleFonts.comicNeue(
                                  fontSize: AppSizes.fontM,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.shapesColor,
                                ),
                              ),
                              Text(
                                'مكتمل',
                                style: GoogleFonts.comicNeue(
                                  fontSize: AppSizes.fontXS,
                                  color: AppColors.shapesColor,
                                ),
                              ),
                            ],
                          ),
                        );
                      }).animate().scale(delay: 400.ms, duration: 300.ms),
                    ],
                  ),
                ),
                
                // Shapes grid
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSizes.paddingM),
                    child: Obx(() {
                      final shapeItems = appController._storageService.getAllShapeItems();
                      
                      return AnimationLimiter(
                        child: GridView.builder(
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 1.0,
                            crossAxisSpacing: AppSizes.paddingM,
                            mainAxisSpacing: AppSizes.paddingM,
                          ),
                          itemCount: shapeItems.length,
                          itemBuilder: (context, index) {
                            final item = shapeItems[index];
                            final progress = appController.getModuleProgress('shapes');
                            final isCompleted = progress?.isItemCompleted(item.name) ?? false;
                            
                            return AnimationConfiguration.staggeredGrid(
                              position: index,
                              duration: const Duration(milliseconds: 600),
                              columnCount: 2,
                              child: ScaleAnimation(
                                child: FadeInAnimation(
                                  child: _buildShapeCard(
                                    item,
                                    isCompleted,
                                    () => _onShapeTap(appController, item),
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

  Widget _buildShapeCard(dynamic item, bool isCompleted, VoidCallback onTap) {
    // Parse color from hex string
    Color shapeColor = AppColors.shapesColor;
    try {
      shapeColor = Color(int.parse(item.color.replaceFirst('#', '0xFF')));
    } catch (e) {
      // Use default color if parsing fails
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isCompleted 
              ? [shapeColor, shapeColor.withOpacity(0.7)]
              : [Colors.white, Colors.grey.shade50],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(AppSizes.radiusL),
          boxShadow: [
            BoxShadow(
              color: isCompleted 
                ? shapeColor.withOpacity(0.3)
                : AppColors.shadowLight,
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(
            color: isCompleted 
              ? shapeColor.withOpacity(0.5)
              : AppColors.shapesColor.withOpacity(0.3),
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
                  child: Icon(
                    Icons.check,
                    color: shapeColor,
                    size: 16,
                  ),
                ),
              ),
            
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Shape visual
                  Container(
                    width: 80,
                    height: 80,
                    child: _buildShapeWidget(item.name, shapeColor, isCompleted),
                  ).animate(onPlay: (controller) => controller.repeat(reverse: true))
                    .scale(
                      begin: const Offset(1.0, 1.0),
                      end: const Offset(1.1, 1.1),
                      duration: 2000.ms,
                    ),
                  
                  const SizedBox(height: AppSizes.paddingS),
                  
                  // Shape name
                  Text(
                    item.name,
                    style: GoogleFonts.comicNeue(
                      fontSize: AppSizes.fontL,
                      fontWeight: FontWeight.bold,
                      color: isCompleted ? Colors.white : AppColors.textPrimary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  
                  const SizedBox(height: AppSizes.paddingXS),
                  
                  // Description
                  Text(
                    item.description,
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

  Widget _buildShapeWidget(String shapeName, Color color, bool isCompleted) {
    final displayColor = isCompleted ? Colors.white : color;
    
    switch (shapeName.toLowerCase()) {
      case 'دائرة':
      case 'circle':
        return Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: displayColor.withOpacity(0.8),
            border: Border.all(color: displayColor, width: 3),
          ),
        );
      
      case 'مربع':
      case 'square':
        return Container(
          decoration: BoxDecoration(
            color: displayColor.withOpacity(0.8),
            border: Border.all(color: displayColor, width: 3),
            borderRadius: BorderRadius.circular(8),
          ),
        );
      
      case 'مثلث':
      case 'triangle':
        return CustomPaint(
          size: const Size(80, 80),
          painter: TrianglePainter(displayColor),
        );
      
      case 'مستطيل':
      case 'rectangle':
        return Container(
          width: 80,
          height: 50,
          decoration: BoxDecoration(
            color: displayColor.withOpacity(0.8),
            border: Border.all(color: displayColor, width: 3),
            borderRadius: BorderRadius.circular(8),
          ),
        );
      
      case 'بيضاوي':
      case 'oval':
        return Container(
          width: 80,
          height: 50,
          decoration: BoxDecoration(
            color: displayColor.withOpacity(0.8),
            border: Border.all(color: displayColor, width: 3),
            borderRadius: BorderRadius.circular(40),
          ),
        );
      
      case 'نجمة':
      case 'star':
        return CustomPaint(
          size: const Size(80, 80),
          painter: StarPainter(displayColor),
        );
      
      default:
        return Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: displayColor.withOpacity(0.8),
            border: Border.all(color: displayColor, width: 3),
          ),
        );
    }
  }

  void _onShapeTap(AppController appController, dynamic item) async {
    // Play shape sound
    await appController._soundService.playShapeSound(item.name);
    
    // Mark as completed
    await appController.markItemCompleted('shapes', item.name);
    
    // Show celebration
    Get.snackbar(
      '🎉 رائع!',
      'لقد تعلمت شكل ${item.name}',
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.shapesColor.withOpacity(0.9),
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
          colors: [AppColors.shapesColor, AppColors.shapesColor.withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.shapesColor.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: const Center(
        child: Text(
          '🐰',
          style: TextStyle(fontSize: 35),
        ),
      ),
    ).animate(onPlay: (controller) => controller.repeat(reverse: true))
      .moveY(begin: 0, end: -10, duration: 2500.ms, curve: Curves.easeInOut);
  }
}

// Custom painters for complex shapes
class TrianglePainter extends CustomPainter {
  final Color color;
  
  TrianglePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(0.8)
      ..style = PaintingStyle.fill;
    
    final strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final path = Path();
    path.moveTo(size.width / 2, 0);
    path.lineTo(0, size.height);
    path.lineTo(size.width, size.height);
    path.close();

    canvas.drawPath(path, paint);
    canvas.drawPath(path, strokePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class StarPainter extends CustomPainter {
  final Color color;
  
  StarPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(0.8)
      ..style = PaintingStyle.fill;
    
    final strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    final path = Path();
    final centerX = size.width / 2;
    final centerY = size.height / 2;
    final outerRadius = size.width / 2;
    final innerRadius = outerRadius * 0.4;

    for (int i = 0; i < 10; i++) {
      final angle = (i * 36 - 90) * (3.14159265359 / 180);
      final radius = i.isEven ? outerRadius : innerRadius;
      final x = centerX + radius * math.cos(angle);
      final y = centerY + radius * math.sin(angle);
      
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();

    canvas.drawPath(path, paint);
    canvas.drawPath(path, strokePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}