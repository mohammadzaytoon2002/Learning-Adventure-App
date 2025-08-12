import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/constants/app_colors.dart';
import '../controllers/app_controller.dart';
import '../widgets/animated_background.dart';

class ParentZoneScreen extends StatefulWidget {
  const ParentZoneScreen({super.key});

  @override
  State<ParentZoneScreen> createState() => _ParentZoneScreenState();
}

class _ParentZoneScreenState extends State<ParentZoneScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final AppController _appController = Get.find<AppController>();
  bool _isPasswordVisible = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background
          const AnimatedBackground(),
          
          // Main content
          SafeArea(
            child: Obx(() => _appController.isParentAuthenticated 
              ? _buildParentDashboard() 
              : _buildLoginScreen()),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginScreen() {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.paddingL),
      child: Column(
        children: [
          // Header
          Row(
            children: [
              GestureDetector(
                onTap: () {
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
                    Icons.close,
                    color: AppColors.textSecondary,
                    size: AppSizes.iconL,
                  ),
                ),
              ).animate()
                .scale(delay: 200.ms, duration: 300.ms),
              
              const Spacer(),
              
              Text(
                '🔒 منطقة الوالدين',
                style: GoogleFonts.comicNeue(
                  fontSize: AppSizes.fontXL,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textSecondary,
                ),
              ).animate()
                .fadeIn(delay: 300.ms, duration: 500.ms),
              
              const Spacer(),
            ],
          ),
          
          const Spacer(),
          
          // Login form
          Container(
            padding: const EdgeInsets.all(AppSizes.paddingXL),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.95),
              borderRadius: BorderRadius.circular(AppSizes.radiusXL),
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadowMedium,
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Lock icon
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.textSecondary.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.lock_outline,
                    size: 40,
                    color: AppColors.textSecondary,
                  ),
                ).animate()
                  .scale(delay: 500.ms, duration: 400.ms, curve: Curves.elasticOut),
                
                const SizedBox(height: AppSizes.paddingL),
                
                Text(
                  'أدخل كلمة المرور',
                  style: GoogleFonts.comicNeue(
                    fontSize: AppSizes.fontXL,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ).animate()
                  .fadeIn(delay: 600.ms, duration: 400.ms),
                
                const SizedBox(height: AppSizes.paddingS),
                
                Text(
                  'للوصول إلى تقارير التقدم وإعدادات التطبيق',
                  style: GoogleFonts.comicNeue(
                    fontSize: AppSizes.fontM,
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ).animate()
                  .fadeIn(delay: 700.ms, duration: 400.ms),
                
                const SizedBox(height: AppSizes.paddingXL),
                
                // Password field
                TextField(
                  controller: _passwordController,
                  obscureText: !_isPasswordVisible,
                  decoration: InputDecoration(
                    labelText: 'كلمة المرور',
                    hintText: 'أدخل كلمة المرور',
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                      icon: Icon(
                        _isPasswordVisible ? Icons.visibility_off : Icons.visibility,
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppSizes.radiusM),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppSizes.radiusM),
                      borderSide: const BorderSide(
                        color: AppColors.textSecondary,
                        width: 2,
                      ),
                    ),
                  ),
                  style: GoogleFonts.comicNeue(fontSize: AppSizes.fontM),
                ).animate()
                  .slideX(delay: 800.ms, duration: 400.ms),
                
                const SizedBox(height: AppSizes.paddingL),
                
                // Login button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _handleLogin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.textSecondary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: AppSizes.paddingM),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppSizes.radiusM),
                      ),
                    ),
                    child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Text(
                          'دخول',
                          style: GoogleFonts.comicNeue(
                            fontSize: AppSizes.fontL,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                  ),
                ).animate()
                  .slideY(delay: 900.ms, duration: 400.ms, begin: 1, end: 0),
                
                const SizedBox(height: AppSizes.paddingM),
                
                // Hint
                Container(
                  padding: const EdgeInsets.all(AppSizes.paddingM),
                  decoration: BoxDecoration(
                    color: AppColors.info.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppSizes.radiusM),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.info_outline,
                        color: AppColors.info,
                        size: AppSizes.iconM,
                      ),
                      const SizedBox(width: AppSizes.paddingS),
                      Expanded(
                        child: Text(
                          'كلمة المرور الافتراضية: parent123',
                          style: GoogleFonts.comicNeue(
                            fontSize: AppSizes.fontS,
                            color: AppColors.info,
                          ),
                        ),
                      ),
                    ],
                  ),
                ).animate()
                  .fadeIn(delay: 1000.ms, duration: 400.ms),
              ],
            ),
          ).animate()
            .scale(delay: 400.ms, duration: 600.ms, curve: Curves.elasticOut),
          
          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildParentDashboard() {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.paddingM),
      child: Column(
        children: [
          // Header
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  _appController.logoutParent();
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
                    color: AppColors.textSecondary,
                    size: AppSizes.iconL,
                  ),
                ),
              ),
              
              const Spacer(),
              
              Text(
                '📊 لوحة تحكم الوالدين',
                style: GoogleFonts.comicNeue(
                  fontSize: AppSizes.fontL,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textSecondary,
                ),
              ),
              
              const Spacer(),
              
              GestureDetector(
                onTap: () {
                  _appController.logoutParent();
                },
                child: Container(
                  padding: const EdgeInsets.all(AppSizes.paddingS),
                  decoration: BoxDecoration(
                    color: AppColors.error.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppSizes.radiusM),
                  ),
                  child: const Icon(
                    Icons.logout,
                    color: AppColors.error,
                    size: AppSizes.iconM,
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: AppSizes.paddingL),
          
          // Dashboard content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Progress overview
                  _buildProgressOverview(),
                  
                  const SizedBox(height: AppSizes.paddingL),
                  
                  // Quick actions
                  _buildQuickActions(),
                  
                  const SizedBox(height: AppSizes.paddingL),
                  
                  // Recent achievements
                  _buildRecentAchievements(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressOverview() {
    return Container(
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
            '📈 نظرة عامة على التقدم',
            style: GoogleFonts.comicNeue(
              fontSize: AppSizes.fontL,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: AppSizes.paddingM),
          
          Obx(() {
            final overallProgress = _appController.getOverallCompletionPercentage();
            final totalTime = _appController.getTotalLearningTime();
            final favoriteModule = _appController.getFavoriteModule();
            
            return Column(
              children: [
                _buildStatRow('📊 التقدم الإجمالي', '${overallProgress.toStringAsFixed(0)}%'),
                _buildStatRow('⏰ وقت التعلم الإجمالي', '${totalTime} دقيقة'),
                _buildStatRow('❤️ الوحدة المفضلة', favoriteModule),
              ],
            );
          }),
        ],
      ),
    ).animate()
      .fadeIn(delay: 200.ms, duration: 600.ms)
      .slideY(begin: 0.3, end: 0);
  }

  Widget _buildStatRow(String label, String value) {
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

  Widget _buildQuickActions() {
    final actions = [
      {'title': '📋 تقرير مفصل', 'color': AppColors.info, 'onTap': () {}},
      {'title': '🏆 الإنجازات', 'color': AppColors.accent, 'onTap': () {}},
      {'title': '⚙️ الإعدادات', 'color': AppColors.textSecondary, 'onTap': () {}},
      {'title': '🔄 إعادة التعيين', 'color': AppColors.error, 'onTap': () => _showResetDialog()},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '⚡ إجراءات سريعة',
          style: GoogleFonts.comicNeue(
            fontSize: AppSizes.fontL,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppSizes.paddingM),
        
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 2.5,
            crossAxisSpacing: AppSizes.paddingM,
            mainAxisSpacing: AppSizes.paddingM,
          ),
          itemCount: actions.length,
          itemBuilder: (context, index) {
            final action = actions[index];
            return GestureDetector(
              onTap: action['onTap'] as VoidCallback,
              child: Container(
                decoration: BoxDecoration(
                  color: (action['color'] as Color).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppSizes.radiusM),
                  border: Border.all(
                    color: (action['color'] as Color).withOpacity(0.3),
                  ),
                ),
                child: Center(
                  child: Text(
                    action['title'] as String,
                    style: GoogleFonts.comicNeue(
                      fontSize: AppSizes.fontM,
                      fontWeight: FontWeight.bold,
                      color: action['color'] as Color,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ).animate()
                .scale(delay: (300 + index * 100).ms, duration: 400.ms),
            );
          },
        ),
      ],
    );
  }

  Widget _buildRecentAchievements() {
    return Container(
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
            '🏆 الإنجازات الحديثة',
            style: GoogleFonts.comicNeue(
              fontSize: AppSizes.fontL,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: AppSizes.paddingM),
          
          // Placeholder for achievements
          Container(
            height: 100,
            decoration: BoxDecoration(
              color: AppColors.accent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppSizes.radiusM),
            ),
            child: Center(
              child: Text(
                'لا توجد إنجازات حديثة\nابدأ التعلم لفتح الإنجازات!',
                style: GoogleFonts.comicNeue(
                  fontSize: AppSizes.fontM,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    ).animate()
      .fadeIn(delay: 600.ms, duration: 600.ms)
      .slideY(begin: 0.3, end: 0);
  }

  Future<void> _handleLogin() async {
    if (_passwordController.text.isEmpty) {
      Get.snackbar(
        'خطأ',
        'يرجى إدخال كلمة المرور',
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.error.withOpacity(0.9),
        colorText: Colors.white,
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 1000));

    final isValid = _appController.authenticateParent(_passwordController.text);

    setState(() {
      _isLoading = false;
    });

    if (!isValid) {
      Get.snackbar(
        'خطأ في كلمة المرور',
        'كلمة المرور غير صحيحة',
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.error.withOpacity(0.9),
        colorText: Colors.white,
      );
    }
  }

  void _showResetDialog() {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusL),
        ),
        title: Text(
          '⚠️ تحذير',
          style: GoogleFonts.comicNeue(
            fontWeight: FontWeight.bold,
            color: AppColors.error,
          ),
        ),
        content: Text(
          'هل أنت متأكد من أنك تريد إعادة تعيين جميع بيانات التطبيق؟\n\nسيتم حذف جميع التقدم والإنجازات بشكل نهائي.',
          style: GoogleFonts.comicNeue(),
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
              _appController.resetAllProgress();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
            ),
            child: Text(
              'إعادة تعيين',
              style: GoogleFonts.comicNeue(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}