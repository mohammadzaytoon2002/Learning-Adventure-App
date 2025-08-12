import 'package:flutter/material.dart';
import 'app_colors.dart';

class AchievementsData {
  static final List<Map<String, dynamic>> achievements = [
    {
      'title': 'أول حرف',
      'description': 'تعلم أول حرف في الأبجدية',
      'emoji': '🌟',
      'color': AppColors.primary,
      'condition': 'first_letter',
    },
    {
      'title': 'خبير الحروف',
      'description': 'أكمل جميع الحروف الأبجدية',
      'emoji': '📚',
      'color': AppColors.alphabetColor,
      'condition': 'complete_alphabet',
    },
    {
      'title': 'أول رقم',
      'description': 'تعلم أول رقم',
      'emoji': '🔢',
      'color': AppColors.numbersColor,
      'condition': 'first_number',
    },
    {
      'title': 'عالم الأرقام',
      'description': 'أكمل جميع الأرقام',
      'emoji': '🧮',
      'color': AppColors.numbersColor,
      'condition': 'complete_numbers',
    },
    {
      'title': 'مستكشف الأشكال',
      'description': 'تعلم جميع الأشكال الهندسية',
      'emoji': '🔶',
      'color': AppColors.shapesColor,
      'condition': 'complete_shapes',
    },
    {
      'title': 'فنان الألوان',
      'description': 'اكتشف جميع الألوان',
      'emoji': '🌈',
      'color': AppColors.colorsColor,
      'condition': 'complete_colors',
    },
    {
      'title': 'موسيقار صغير',
      'description': 'تعلم جميع الآلات الموسيقية',
      'emoji': '🎵',
      'color': AppColors.musicColor,
      'condition': 'complete_music',
    },
    {
      'title': 'بطل الألعاب',
      'description': 'أكمل جميع الألعاب التعليمية',
      'emoji': '🎮',
      'color': AppColors.gamesColor,
      'condition': 'complete_games',
    },
    {
      'title': 'متعلم نشيط',
      'description': 'أكمل 3 وحدات تعليمية',
      'emoji': '⭐',
      'color': AppColors.success,
      'condition': 'complete_three_modules',
    },
    {
      'title': 'العبقري الصغير',
      'description': 'أكمل جميع الوحدات التعليمية',
      'emoji': '🏆',
      'color': AppColors.accent,
      'condition': 'complete_all_modules',
    },
    {
      'title': 'الطالب المجتهد',
      'description': 'اقض 60 دقيقة في التعلم',
      'emoji': '⏰',
      'color': AppColors.info,
      'condition': 'learning_time_60',
    },
    {
      'title': 'النجم المضيء',
      'description': 'احصل على درجة 100% في جميع الوحدات',
      'emoji': '✨',
      'color': AppColors.warning,
      'condition': 'perfect_score',
    },
  ];
}