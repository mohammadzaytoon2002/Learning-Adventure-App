import 'package:flutter/material.dart';
import 'dart:math' as math;

class AppColors {
  // Primary Colors - ألوان أساسية
  static const Color primary = Color(0xFFFF6B6B);
  static const Color secondary = Color(0xFF4ECDC4);
  static const Color accent = Color(0xFFFFE66D);
  
  // Module Specific Colors - ألوان خاصة بكل وحدة
  static const Color alphabetColor = Color(0xFFFF6B6B);
  static const Color numbersColor = Color(0xFF4299E1);
  static const Color shapesColor = Color(0xFF48BB78);
  static const Color colorsColor = Color(0xFF9F7AEA);
  static const Color musicColor = Color(0xFFED8936);
  static const Color gamesColor = Color(0xFFE53E3E);
  
  // Status Colors - ألوان الحالة
  static const Color success = Color(0xFF48BB78);
  static const Color error = Color(0xFFE53E3E);
  static const Color warning = Color(0xFFD69E2E);
  static const Color info = Color(0xFF3182CE);
  
  // Background Colors - ألوان الخلفية
  static const Color backgroundLight = Color(0xFFFFF8E7);
  static const Color backgroundDark = Color(0xFF1A202C);
  
  // Text Colors - ألوان النص
  static const Color textPrimary = Color(0xFF2D3748);
  static const Color textSecondary = Color(0xFF718096);
  static const Color textLight = Color(0xFFF7FAFC);
  
  // Shadow Colors - ألوان الظل
  static const Color shadowLight = Color(0x1A000000);
  static const Color shadowMedium = Color(0x33000000);
  static const Color shadowDark = Color(0x4D000000);
  
  // Gradients - التدرجات
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, Color(0xFFFF8E8E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient secondaryGradient = LinearGradient(
    colors: [secondary, Color(0xFF6EDDD6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient backgroundGradient = LinearGradient(
    colors: [
      Color(0xFFFFE5B4), // Peach
      Color(0xFFFFCCE5), // Light Pink
      Color(0xFFE5CCFF), // Light Purple
      Color(0xFFCCE5FF), // Light Blue
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.33, 0.66, 1.0],
  );
  
  static const LinearGradient cardGradient = LinearGradient(
    colors: [Colors.white, Color(0xFFF8F9FA)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  
  // Child-friendly Color Palette - لوحة ألوان مناسبة للأطفال
  static const List<Color> childFriendlyColors = [
    Color(0xFFFF6B6B), // Red
    Color(0xFF4ECDC4), // Teal
    Color(0xFFFFE66D), // Yellow
    Color(0xFF95E1D3), // Mint
    Color(0xFFFFB6C1), // Light Pink
    Color(0xFFDDA0DD), // Plum
    Color(0xFF98FB98), // Pale Green
    Color(0xFFFFDAB9), // Peach Puff
    Color(0xFF87CEEB), // Sky Blue
    Color(0xFFF0E68C), // Khaki
  ];
  
  // Helper method to get random child-friendly color
  static Color getRandomChildColor() {
    final random = math.Random();
    return childFriendlyColors[random.nextInt(childFriendlyColors.length)];
  }
  
  // Helper method to get color by name
  static Color getColorByName(String colorName) {
    switch (colorName.toLowerCase()) {
      case 'أحمر':
      case 'red':
        return const Color(0xFFE53E3E);
      case 'أزرق':
      case 'blue':
        return const Color(0xFF3182CE);
      case 'أصفر':
      case 'yellow':
        return const Color(0xFFD69E2E);
      case 'أخضر':
      case 'green':
        return const Color(0xFF38A169);
      case 'برتقالي':
      case 'orange':
        return const Color(0xFFDD6B20);
      case 'بنفسجي':
      case 'purple':
        return const Color(0xFF805AD5);
      case 'وردي':
      case 'pink':
        return const Color(0xFFD53F8C);
      case 'بني':
      case 'brown':
        return const Color(0xFF8B4513);
      case 'أسود':
      case 'black':
        return const Color(0xFF2D3748);
      case 'أبيض':
      case 'white':
        return const Color(0xFFF7FAFC);
      case 'رمادي':
      case 'gray':
        return const Color(0xFF718096);
      case 'ذهبي':
      case 'gold':
        return const Color(0xFFD4AF37);
      default:
        return primary;
    }
  }
}

// App Sizes - أحجام التطبيق
class AppSizes {
  // Padding - المسافات الداخلية
  static const double paddingXS = 4.0;
  static const double paddingS = 8.0;
  static const double paddingM = 16.0;
  static const double paddingL = 24.0;
  static const double paddingXL = 32.0;
  static const double paddingXXL = 48.0;
  
  // Border Radius - نصف قطر الحدود
  static const double radiusXS = 4.0;
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 24.0;
  static const double radiusXXL = 32.0;
  
  // Font Sizes - أحجام الخط
  static const double fontXS = 10.0;
  static const double fontS = 12.0;
  static const double fontM = 16.0;
  static const double fontL = 20.0;
  static const double fontXL = 24.0;
  static const double fontXXL = 32.0;
  static const double fontXXXL = 48.0;
  
  // Icon Sizes - أحجار الأيقونات
  static const double iconXS = 12.0;
  static const double iconS = 16.0;
  static const double iconM = 20.0;
  static const double iconL = 24.0;
  static const double iconXL = 32.0;
  static const double iconXXL = 48.0;
  
  // Animation Durations - مدة الرسوم المتحركة
  static const Duration animationFast = Duration(milliseconds: 150);
  static const Duration animationNormal = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);
  static const Duration animationVerySlow = Duration(milliseconds: 1000);
  
  // Screen Breakpoints - نقاط كسر الشاشة
  static const double mobileBreakpoint = 768;
  static const double tabletBreakpoint = 1024;
  static const double desktopBreakpoint = 1440;
}

// App Strings - نصوص التطبيق
class AppStrings {
  // App Info
  static const String appName = 'مغامرة التعلم';
  static const String appNameEnglish = 'Learning Adventure';
  static const String appVersion = '1.0.0';
  
  // General
  static const String loading = 'جاري التحميل...';
  static const String error = 'خطأ';
  static const String success = 'نجح';
  static const String cancel = 'إلغاء';
  static const String ok = 'موافق';
  static const String yes = 'نعم';
  static const String no = 'لا';
  static const String back = 'رجوع';
  static const String next = 'التالي';
  static const String previous = 'السابق';
  static const String finish = 'إنهاء';
  static const String start = 'ابدأ';
  static const String retry = 'إعادة المحاولة';
  
  // Modules
  static const String alphabet = 'الحروف الأبجدية';
  static const String numbers = 'الأرقام';
  static const String shapes = 'الأشكال الهندسية';
  static const String colors = 'الألوان';
  static const String music = 'الموسيقى';
  static const String games = 'الألعاب';
  
  // Messages
  static const String welcomeMessage = 'أهلاً وسهلاً في مغامرة التعلم!';
  static const String selectModuleMessage = 'اختر وحدة تعليمية للبدء';
  static const String congratulationsMessage = 'مبروك! لقد أكملت الدرس بنجاح';
  static const String tryAgainMessage = 'حاول مرة أخرى';
  static const String excellentMessage = 'ممتاز! استمر في التعلم';
  
  // Parent Zone
  static const String parentZone = 'منطقة الوالدين';
  static const String parentPassword = 'كلمة مرور الوالدين';
  static const String enterPassword = 'أدخل كلمة المرور';
  static const String wrongPassword = 'كلمة المرور خاطئة';
  static const String defaultPassword = 'parent123';
  
  // Progress
  static const String progress = 'التقدم';
  static const String completed = 'مكتمل';
  static const String inProgress = 'قيد التنفيذ';
  static const String notStarted = 'لم يبدأ';
  static const String overallProgress = 'التقدم الإجمالي';
  static const String totalTime = 'الوقت الإجمالي';
  static const String favoriteModule = 'الوحدة المفضلة';
}