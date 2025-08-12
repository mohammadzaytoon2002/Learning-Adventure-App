import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/constants/app_colors.dart';
import '../controllers/app_controller.dart';
import '../widgets/animated_background.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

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
                
                // Settings content
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(AppSizes.paddingM),
                    child: Column(
                      children: [
                        _buildSoundSettings(appController),
                        const SizedBox(height: AppSizes.paddingL),
                        _buildLanguageSettings(),
                        const SizedBox(height: AppSizes.paddingL),
                        _buildParentSettings(),
                        const SizedBox(height: AppSizes.paddingL),
                        _buildAboutSection(),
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
                color: AppColors.textSecondary,
                size: AppSizes.iconL,
              ),
            ),
          ).animate().scale(delay: 200.ms, duration: 300.ms),
          
          const Spacer(),
          
          Column(
            children: [
              Text(
                '⚙️ الإعدادات ⚙️',
                style: GoogleFonts.comicNeue(
                  fontSize: AppSizes.fontXL,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textSecondary,
                ),
              ),
              Text(
                'تخصيص تجربة التعلم',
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

  Widget _buildSoundSettings(AppController appController) {
    return _buildSettingsCard(
      title: '🔊 إعدادات الصوت',
      children: [
        Obx(() => _buildSettingRow(
          icon: appController.isSoundEnabled ? Icons.volume_up : Icons.volume_off,
          title: 'تشغيل الأصوات',
          subtitle: 'تشغيل الأصوات والتأثيرات الصوتية',
          trailing: Switch(
            value: appController.isSoundEnabled,
            onChanged: (value) => appController.toggleSound(),
            activeColor: AppColors.success,
          ),
        )),
        
        Obx(() => _buildSettingRow(
          icon: Icons.music_note,
          title: 'الموسيقى الخلفية',
          subtitle: 'تشغيل الموسيقى في الخلفية',
          trailing: Switch(
            value: appController.isMusicEnabled,
            onChanged: (value) => appController.toggleMusic(),
            activeColor: AppColors.musicColor,
          ),
        )),
        
        _buildSettingRow(
          icon: Icons.volume_up,
          title: 'مستوى الصوت',
          subtitle: 'التحكم في مستوى الصوت',
          trailing: const Icon(Icons.chevron_right),
          onTap: () => _showVolumeDialog(),
        ),
      ],
    );
  }

  Widget _buildLanguageSettings() {
    return _buildSettingsCard(
      title: '🌐 إعدادات اللغة',
      children: [
        _buildSettingRow(
          icon: Icons.language,
          title: 'اللغة',
          subtitle: 'العربية',
          trailing: const Icon(Icons.chevron_right),
          onTap: () => _showLanguageDialog(),
        ),
      ],
    );
  }

  Widget _buildParentSettings() {
    return _buildSettingsCard(
      title: '👨‍👩‍👧‍👦 إعدادات الوالدين',
      children: [
        _buildSettingRow(
          icon: Icons.lock,
          title: 'تغيير كلمة المرور',
          subtitle: 'تغيير كلمة مرور منطقة الوالدين',
          trailing: const Icon(Icons.chevron_right),
          onTap: () => _showPasswordDialog(),
        ),
        
        _buildSettingRow(
          icon: Icons.schedule,
          title: 'تحديد وقت اللعب',
          subtitle: 'تعيين حدود زمنية للاستخدام',
          trailing: const Icon(Icons.chevron_right),
          onTap: () => _showTimeDialog(),
        ),
      ],
    );
  }

  Widget _buildAboutSection() {
    return _buildSettingsCard(
      title: 'ℹ️ حول التطبيق',
      children: [
        _buildSettingRow(
          icon: Icons.info,
          title: 'إصدار التطبيق',
          subtitle: '1.0.0',
          trailing: const SizedBox(),
        ),
        
        _buildSettingRow(
          icon: Icons.help,
          title: 'المساعدة والدعم',
          subtitle: 'الحصول على مساعدة',
          trailing: const Icon(Icons.chevron_right),
          onTap: () => _showHelpDialog(),
        ),
        
        _buildSettingRow(
          icon: Icons.privacy_tip,
          title: 'سياسة الخصوصية',
          subtitle: 'معلومات حول الخصوصية',
          trailing: const Icon(Icons.chevron_right),
          onTap: () => _showPrivacyDialog(),
        ),
      ],
    );
  }

  Widget _buildSettingsCard({
    required String title,
    required List<Widget> children,
  }) {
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
            title,
            style: GoogleFonts.comicNeue(
              fontSize: AppSizes.fontL,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: AppSizes.paddingM),
          
          ...children,
        ],
      ),
    ).animate()
      .slideY(begin: 0.3, end: 0, duration: 600.ms)
      .fadeIn(duration: 400.ms);
  }

  Widget _buildSettingRow({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppSizes.paddingS),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppSizes.paddingS),
              decoration: BoxDecoration(
                color: AppColors.textSecondary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppSizes.radiusS),
              ),
              child: Icon(
                icon,
                color: AppColors.textSecondary,
                size: AppSizes.iconM,
              ),
            ),
            
            const SizedBox(width: AppSizes.paddingM),
            
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.comicNeue(
                      fontSize: AppSizes.fontM,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: GoogleFonts.comicNeue(
                      fontSize: AppSizes.fontS,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            
            trailing,
          ],
        ),
      ),
    );
  }

  void _showVolumeDialog() {
    Get.dialog(
      AlertDialog(
        title: Text(
          'مستوى الصوت',
          style: GoogleFonts.comicNeue(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'قريباً... سيتم إضافة تحكم مستوى الصوت',
              style: GoogleFonts.comicNeue(),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('موافق', style: GoogleFonts.comicNeue()),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog() {
    Get.dialog(
      AlertDialog(
        title: Text(
          'اختيار اللغة',
          style: GoogleFonts.comicNeue(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'حالياً اللغة العربية فقط متاحة.\nالمزيد من اللغات قريباً!',
              style: GoogleFonts.comicNeue(),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('موافق', style: GoogleFonts.comicNeue()),
          ),
        ],
      ),
    );
  }

  void _showPasswordDialog() {
    Get.dialog(
      AlertDialog(
        title: Text(
          'تغيير كلمة المرور',
          style: GoogleFonts.comicNeue(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'هذه الميزة ستكون متاحة في التحديث القادم.',
              style: GoogleFonts.comicNeue(),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('موافق', style: GoogleFonts.comicNeue()),
          ),
        ],
      ),
    );
  }

  void _showTimeDialog() {
    Get.dialog(
      AlertDialog(
        title: Text(
          'تحديد وقت اللعب',
          style: GoogleFonts.comicNeue(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'قريباً... ستتمكن من تحديد أوقات اللعب والراحة.',
              style: GoogleFonts.comicNeue(),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('موافق', style: GoogleFonts.comicNeue()),
          ),
        ],
      ),
    );
  }

  void _showHelpDialog() {
    Get.dialog(
      AlertDialog(
        title: Text(
          'المساعدة والدعم',
          style: GoogleFonts.comicNeue(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'مرحباً بك في تطبيق مغامرة التعلم!',
              style: GoogleFonts.comicNeue(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppSizes.paddingS),
            Text(
              '• اضغط على الوحدات للتعلم\n• استخدم منطقة الوالدين لمتابعة التقدم\n• استمتع بالتعلم مع الأصوات والألوان!',
              style: GoogleFonts.comicNeue(),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('فهمت', style: GoogleFonts.comicNeue()),
          ),
        ],
      ),
    );
  }

  void _showPrivacyDialog() {
    Get.dialog(
      AlertDialog(
        title: Text(
          'سياسة الخصوصية',
          style: GoogleFonts.comicNeue(fontWeight: FontWeight.bold),
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'نحن نحترم خصوصيتك:',
                style: GoogleFonts.comicNeue(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: AppSizes.paddingS),
              Text(
                '• جميع البيانات محفوظة محلياً على الجهاز\n• لا نجمع أي معلومات شخصية\n• لا نرسل البيانات لخوادم خارجية\n• التطبيق آمن 100% للأطفال',
                style: GoogleFonts.comicNeue(),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('موافق', style: GoogleFonts.comicNeue()),
          ),
        ],
      ),
    );
  }
}