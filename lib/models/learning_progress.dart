import 'package:hive/hive.dart';

part 'learning_progress.g.dart';

@HiveType(typeId: 0)
class LearningProgress extends HiveObject {
  @HiveField(0)
  String moduleId;
  
  @HiveField(1)
  String moduleName;
  
  @HiveField(2)
  double completionPercentage;
  
  @HiveField(3)
  int totalTimeSpent; // in minutes
  
  @HiveField(4)
  DateTime lastAccessed;
  
  @HiveField(5)
  List<String> completedItems;
  
  @HiveField(6)
  int totalItems;
  
  @HiveField(7)
  Map<String, dynamic> additionalData;

  LearningProgress({
    required this.moduleId,
    required this.moduleName,
    this.completionPercentage = 0.0,
    this.totalTimeSpent = 0,
    required this.lastAccessed,
    this.completedItems = const [],
    this.totalItems = 0,
    this.additionalData = const {},
  });

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'moduleId': moduleId,
      'moduleName': moduleName,
      'completionPercentage': completionPercentage,
      'totalTimeSpent': totalTimeSpent,
      'lastAccessed': lastAccessed.toIso8601String(),
      'completedItems': completedItems,
      'totalItems': totalItems,
      'additionalData': additionalData,
    };
  }

  // Create from JSON
  factory LearningProgress.fromJson(Map<String, dynamic> json) {
    return LearningProgress(
      moduleId: json['moduleId'],
      moduleName: json['moduleName'],
      completionPercentage: json['completionPercentage']?.toDouble() ?? 0.0,
      totalTimeSpent: json['totalTimeSpent'] ?? 0,
      lastAccessed: DateTime.parse(json['lastAccessed']),
      completedItems: List<String>.from(json['completedItems'] ?? []),
      totalItems: json['totalItems'] ?? 0,
      additionalData: Map<String, dynamic>.from(json['additionalData'] ?? {}),
    );
  }

  // Update completion percentage
  void updateCompletion() {
    if (totalItems > 0) {
      completionPercentage = (completedItems.length / totalItems) * 100;
    }
  }

  // Add completed item
  void addCompletedItem(String itemId) {
    if (!completedItems.contains(itemId)) {
      completedItems.add(itemId);
      updateCompletion();
      lastAccessed = DateTime.now();
      save(); // Save to Hive
    }
  }

  // Add time spent
  void addTimeSpent(int minutes) {
    totalTimeSpent += minutes;
    lastAccessed = DateTime.now();
    save(); // Save to Hive
  }

  // Check if item is completed
  bool isItemCompleted(String itemId) {
    return completedItems.contains(itemId);
  }

  @override
  String toString() {
    return 'LearningProgress(moduleId: $moduleId, completion: $completionPercentage%)';
  }
}

// Alphabet Item Model
@HiveType(typeId: 1)
class AlphabetItem extends HiveObject {
  @HiveField(0)
  String letter;
  
  @HiveField(1)
  String word;
  
  @HiveField(2)
  String emoji;
  
  @HiveField(3)
  String soundPath;
  
  @HiveField(4)
  bool isCompleted;

  AlphabetItem({
    required this.letter,
    required this.word,
    required this.emoji,
    this.soundPath = '',
    this.isCompleted = false,
  });
}

// Number Item Model
@HiveType(typeId: 2)
class NumberItem extends HiveObject {
  @HiveField(0)
  int number;
  
  @HiveField(1)
  String word;
  
  @HiveField(2)
  List<String> visualItems;
  
  @HiveField(3)
  String soundPath;
  
  @HiveField(4)
  bool isCompleted;

  NumberItem({
    required this.number,
    required this.word,
    required this.visualItems,
    this.soundPath = '',
    this.isCompleted = false,
  });
}

// Shape Item Model
@HiveType(typeId: 3)
class ShapeItem extends HiveObject {
  @HiveField(0)
  String name;
  
  @HiveField(1)
  String svgPath;
  
  @HiveField(2)
  String color;
  
  @HiveField(3)
  String description;
  
  @HiveField(4)
  bool isCompleted;

  ShapeItem({
    required this.name,
    required this.svgPath,
    required this.color,
    required this.description,
    this.isCompleted = false,
  });
}

// User Settings Model
@HiveType(typeId: 4)
class UserSettings extends HiveObject {
  @HiveField(0)
  bool soundEnabled;
  
  @HiveField(1)
  bool musicEnabled;
  
  @HiveField(2)
  double soundVolume;
  
  @HiveField(3)
  String selectedLanguage;
  
  @HiveField(4)
  bool parentModeEnabled;
  
  @HiveField(5)
  String parentPassword;
  
  @HiveField(6)
  DateTime lastParentAccess;

  UserSettings({
    this.soundEnabled = true,
    this.musicEnabled = true,
    this.soundVolume = 0.8,
    this.selectedLanguage = 'ar',
    this.parentModeEnabled = false,
    this.parentPassword = 'parent123',
    required this.lastParentAccess,
  });

  Map<String, dynamic> toJson() {
    return {
      'soundEnabled': soundEnabled,
      'musicEnabled': musicEnabled,
      'soundVolume': soundVolume,
      'selectedLanguage': selectedLanguage,
      'parentModeEnabled': parentModeEnabled,
      'parentPassword': parentPassword,
      'lastParentAccess': lastParentAccess.toIso8601String(),
    };
  }

  factory UserSettings.fromJson(Map<String, dynamic> json) {
    return UserSettings(
      soundEnabled: json['soundEnabled'] ?? true,
      musicEnabled: json['musicEnabled'] ?? true,
      soundVolume: json['soundVolume']?.toDouble() ?? 0.8,
      selectedLanguage: json['selectedLanguage'] ?? 'ar',
      parentModeEnabled: json['parentModeEnabled'] ?? false,
      parentPassword: json['parentPassword'] ?? 'parent123',
      lastParentAccess: DateTime.parse(
        json['lastParentAccess'] ?? DateTime.now().toIso8601String(),
      ),
    );
  }
}