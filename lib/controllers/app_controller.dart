import 'package:get/get.dart';
import '../core/services/storage_service.dart';
import '../core/services/database_service.dart';
import '../core/services/sound_service.dart';
import '../models/learning_progress.dart';

class AppController extends GetxController {
  final StorageService _storageService = Get.find<StorageService>();
  final DatabaseService _databaseService = Get.find<DatabaseService>();
  final SoundService _soundService = Get.find<SoundService>();

  // Current screen state
  final RxString _currentScreen = 'home'.obs;
  String get currentScreen => _currentScreen.value;

  // Loading state
  final RxBool _isLoading = false.obs;
  bool get isLoading => _isLoading.value;

  // User settings
  final Rx<UserSettings> _userSettings = UserSettings(lastParentAccess: DateTime.now()).obs;
  UserSettings get userSettings => _userSettings.value;

  // Learning progress for all modules
  final RxMap<String, LearningProgress> _learningProgress = <String, LearningProgress>{}.obs;
  Map<String, LearningProgress> get learningProgress => _learningProgress;

  // Parent zone authentication
  final RxBool _isParentAuthenticated = false.obs;
  bool get isParentAuthenticated => _isParentAuthenticated.value;

  // Current session tracking
  DateTime? _sessionStartTime;
  String? _currentModule;
  int _sessionItemsCompleted = 0;

  @override
  void onInit() {
    super.onInit();
    _loadUserData();
    _startBackgroundMusic();
  }

  void _loadUserData() {
    // Load user settings
    _userSettings.value = _storageService.getUserSettings();
    
    // Load learning progress for all modules
    final allProgress = _storageService.getAllLearningProgress();
    for (final progress in allProgress) {
      _learningProgress[progress.moduleId] = progress;
    }
  }

  void _startBackgroundMusic() {
    if (_userSettings.value.musicEnabled) {
      _soundService.playBackgroundMusic();
    }
  }

  // Navigation Methods
  void navigateToScreen(String screen) {
    _soundService.playButtonClick();
    _currentScreen.value = screen;
    
    // Log user action
    _databaseService.logUserAction(
      actionType: 'navigation',
      additionalData: {'destination': screen},
    );
  }

  void navigateToModule(String moduleId) {
    _soundService.playButtonClick();
    _currentScreen.value = moduleId;
    _startLearningSession(moduleId);
    
    // Log module access
    _databaseService.logUserAction(
      actionType: 'module_access',
      moduleId: moduleId,
    );
  }

  void navigateBack() {
    _soundService.playButtonClick();
    
    // End current learning session if any
    if (_currentModule != null) {
      _endLearningSession();
    }
    
    _currentScreen.value = 'home';
  }

  // Learning Session Management
  void _startLearningSession(String moduleId) {
    _sessionStartTime = DateTime.now();
    _currentModule = moduleId;
    _sessionItemsCompleted = 0;
  }

  Future<void> _endLearningSession() async {
    if (_sessionStartTime == null || _currentModule == null) return;

    final duration = DateTime.now().difference(_sessionStartTime!).inMinutes;
    
    // Calculate accuracy (simplified for demo)
    final progress = _learningProgress[_currentModule!];
    double accuracy = 85.0; // Default accuracy
    if (progress != null && progress.totalItems > 0) {
      accuracy = (progress.completedItems.length / progress.totalItems) * 100;
    }

    // Save session to database
    await _databaseService.insertLearningSession(
      moduleId: _currentModule!,
      sessionDate: _sessionStartTime!,
      durationMinutes: duration,
      itemsCompleted: _sessionItemsCompleted,
      accuracyPercentage: accuracy,
    );

    // Reset session tracking
    _sessionStartTime = null;
    _currentModule = null;
    _sessionItemsCompleted = 0;
  }

  // Learning Progress Methods
  Future<void> markItemCompleted(String moduleId, String itemId) async {
    // Update local progress
    await _storageService.updateModuleProgress(moduleId, itemId);
    
    // Reload progress
    final updatedProgress = _storageService.getLearningProgress(moduleId);
    if (updatedProgress != null) {
      _learningProgress[moduleId] = updatedProgress;
    }

    // Update session tracking
    _sessionItemsCompleted++;

    // Check for achievements
    if (updatedProgress != null) {
      final unlockedAchievements = await _databaseService.checkAndUnlockAchievements(
        moduleId, 
        updatedProgress,
      );
      
      // Show achievement notifications
      for (final achievementId in unlockedAchievements) {
        _showAchievementUnlocked(achievementId);
      }
    }

    // Play success sound
    _soundService.playSuccess();

    // Log completion
    _databaseService.logUserAction(
      actionType: 'item_completed',
      moduleId: moduleId,
      itemId: itemId,
    );
  }

  void _showAchievementUnlocked(String achievementId) {
    _soundService.playAchievementUnlocked();
    
    // Show snackbar or dialog
    Get.snackbar(
      '🏆 إنجاز جديد!',
      'لقد فتحت إنجازاً جديداً!',
      snackPosition: SnackPosition.TOP,
      duration: const Duration(seconds: 3),
    );
  }

  // Parent Zone Methods
  bool authenticateParent(String password) {
    final isValid = password == _userSettings.value.parentPassword;
    
    if (isValid) {
      _isParentAuthenticated.value = true;
      _userSettings.value.lastParentAccess = DateTime.now();
      _storageService.saveUserSettings(_userSettings.value);
      
      // Log parent access
      _databaseService.logUserAction(actionType: 'parent_access');
    }
    
    return isValid;
  }

  void logoutParent() {
    _isParentAuthenticated.value = false;
  }

  // Settings Methods
  void toggleSound() {
    _soundService.toggleSound();
    _userSettings.value = _storageService.getUserSettings();
  }

  void toggleMusic() {
    _soundService.toggleMusic();
    _userSettings.value = _storageService.getUserSettings();  
  }

  void setSoundVolume(double volume) {
    _soundService.setSoundVolume(volume);
    _userSettings.value = _storageService.getUserSettings();
  }

  void updateParentPassword(String newPassword) {
    _userSettings.value.parentPassword = newPassword;
    _storageService.saveUserSettings(_userSettings.value);
  }

  // Analytics Methods
  Future<Map<String, dynamic>> getOverallStats() async {
    return await _databaseService.getOverallStats();
  }

  Future<List<Map<String, dynamic>>> getModuleStats() async {
    return await _databaseService.getModuleStats();
  }

  Future<List<Map<String, dynamic>>> getWeeklyProgress() async {
    return await _databaseService.getWeeklyProgress();
  }

  Future<List<Map<String, dynamic>>> getUnlockedAchievements() async {
    return await _databaseService.getUnlockedAchievements();
  }

  // Get learning progress for specific module
  LearningProgress? getModuleProgress(String moduleId) {
    return _learningProgress[moduleId];
  }

  // Get completion percentage for all modules
  double getOverallCompletionPercentage() {
    if (_learningProgress.isEmpty) return 0.0;
    
    double totalCompletion = 0.0;
    for (final progress in _learningProgress.values) {
      totalCompletion += progress.completionPercentage;
    }
    
    return totalCompletion / _learningProgress.length;
  }

  // Get total learning time
  int getTotalLearningTime() {
    int totalTime = 0;
    for (final progress in _learningProgress.values) {
      totalTime += progress.totalTimeSpent;
    }
    return totalTime;
  }

  // Get favorite module (most time spent)
  String getFavoriteModule() {
    if (_learningProgress.isEmpty) return 'غير محدد';
    
    String favoriteModule = 'غير محدد';
    int maxTime = 0;
    
    for (final progress in _learningProgress.values) {
      if (progress.totalTimeSpent > maxTime) {
        maxTime = progress.totalTimeSpent;
        favoriteModule = progress.moduleName;
      }
    }
    
    return favoriteModule;
  }

  // Reset all progress (for testing/demo)
  Future<void> resetAllProgress() async {
    await _storageService.clearAllData();
    _learningProgress.clear();
    _loadUserData();
    
    Get.snackbar(
      '🔄 تم إعادة التعيين',
      'تم مسح جميع البيانات بنجاح',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Loading state management
  void setLoading(bool loading) {
    _isLoading.value = loading;
  }

  // Handle app lifecycle
  void onAppPaused() {
    _soundService.pauseBackgroundMusic();
    
    // End current session if any
    if (_currentModule != null) {
      _endLearningSession();
    }
  }

  void onAppResumed() {
    if (_userSettings.value.musicEnabled) {
      _soundService.resumeBackgroundMusic();
    }
  }

  @override
  void onClose() {
    // End current session
    if (_currentModule != null) {
      _endLearningSession();
    }
    super.onClose();
  }
}