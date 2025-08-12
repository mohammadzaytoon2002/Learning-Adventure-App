import '../constants/achievements_data.dart';
import '../../controllers/app_controller.dart';

class AchievementsHelper {
  static bool isAchievementUnlocked(AppController appController, Map<String, dynamic> achievement) {
    final condition = achievement['condition'] as String;
    
    switch (condition) {
      case 'first_letter':
        final alphabetProgress = appController.getModuleProgress('alphabet');
        return alphabetProgress != null && alphabetProgress.completedItems.isNotEmpty;
      
      case 'complete_alphabet':
        final alphabetProgress = appController.getModuleProgress('alphabet');
        return alphabetProgress != null && alphabetProgress.completionPercentage >= 100;
      
      case 'first_number':
        final numbersProgress = appController.getModuleProgress('numbers');
        return numbersProgress != null && numbersProgress.completedItems.isNotEmpty;
      
      case 'complete_numbers':
        final numbersProgress = appController.getModuleProgress('numbers');
        return numbersProgress != null && numbersProgress.completionPercentage >= 100;
      
      case 'complete_shapes':
        final shapesProgress = appController.getModuleProgress('shapes');
        return shapesProgress != null && shapesProgress.completionPercentage >= 100;
      
      case 'complete_colors':
        final colorsProgress = appController.getModuleProgress('colors');
        return colorsProgress != null && colorsProgress.completionPercentage >= 100;
      
      case 'complete_music':
        final musicProgress = appController.getModuleProgress('music');
        return musicProgress != null && musicProgress.completionPercentage >= 100;
      
      case 'complete_games':
        final gamesProgress = appController.getModuleProgress('games');
        return gamesProgress != null && gamesProgress.completionPercentage >= 100;
      
      case 'complete_three_modules':
        return getCompletedModulesCount(appController) >= 3;
      
      case 'complete_all_modules':
        return getCompletedModulesCount(appController) >= 6;
      
      case 'learning_time_60':
        return appController.getTotalLearningTime() >= 60;
      
      case 'perfect_score':
        final overallProgress = appController.getOverallCompletionPercentage();
        return overallProgress >= 100;
      
      default:
        return false;
    }
  }

  static int getCompletedModulesCount(AppController appController) {
    int count = 0;
    final modules = ['alphabet', 'numbers', 'shapes', 'colors', 'music', 'games'];
    
    for (String module in modules) {
      final progress = appController.getModuleProgress(module);
      if (progress != null && progress.completionPercentage >= 100) {
        count++;
      }
    }
    
    return count;
  }

  static int getUnlockedAchievementsCount(AppController appController) {
    int count = 0;
    
    for (var achievement in AchievementsData.achievements) {
      if (isAchievementUnlocked(appController, achievement)) {
        count++;
      }
    }
    
    return count;
  }
}