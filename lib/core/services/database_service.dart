import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../models/learning_progress.dart';

class DatabaseService extends GetxService {
  static Database? _database;

  Database get database => _database!;

  Future<DatabaseService> init() async {
    await _initDatabase();
    return this;
  }

  Future<void> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'learning_adventure.db');
    
    _database = await openDatabase(
      path,
      version: 1,
      onCreate: _createDatabase,
      onUpgrade: _upgradeDatabase,
    );
  }

  Future<void> _createDatabase(Database db, int version) async {
    // Learning Sessions Table - جلسات التعلم
    await db.execute('''
      CREATE TABLE learning_sessions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        module_id TEXT NOT NULL,
        session_date TEXT NOT NULL,
        duration_minutes INTEGER NOT NULL,
        items_completed INTEGER NOT NULL,
        accuracy_percentage REAL NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');

    // Daily Progress Table - التقدم اليومي
    await db.execute('''
      CREATE TABLE daily_progress (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        date TEXT NOT NULL UNIQUE,
        total_time_minutes INTEGER NOT NULL,
        modules_accessed TEXT NOT NULL,
        achievements_unlocked TEXT NOT NULL,
        total_score INTEGER NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');

    // User Actions Table - إجراءات المستخدم
    await db.execute('''
      CREATE TABLE user_actions (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        action_type TEXT NOT NULL,
        module_id TEXT,
        item_id TEXT,
        timestamp TEXT NOT NULL,
        additional_data TEXT
      )
    ''');

    // Achievements Table - الإنجازات
    await db.execute('''
      CREATE TABLE achievements (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        achievement_id TEXT NOT NULL UNIQUE,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        icon TEXT NOT NULL,
        unlocked_at TEXT,
        is_unlocked INTEGER DEFAULT 0
      )
    ''');

    // Parent Reports Table - تقارير الوالدين
    await db.execute('''
      CREATE TABLE parent_reports (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        report_date TEXT NOT NULL,
        report_type TEXT NOT NULL,
        report_data TEXT NOT NULL,
        created_at TEXT NOT NULL
      )
    ''');

    // Initialize default achievements
    await _initializeAchievements(db);
  }

  Future<void> _upgradeDatabase(Database db, int oldVersion, int newVersion) async {
    // Handle database upgrades here
    if (oldVersion < newVersion) {
      // Add migration logic here
    }
  }

  Future<void> _initializeAchievements(Database db) async {
    final achievements = [
      {
        'achievement_id': 'first_letter',
        'title': 'أول حرف!',
        'description': 'تعلمت أول حرف من الأبجدية',
        'icon': '🎯'
      },
      {
        'achievement_id': 'alphabet_master',
        'title': 'خبير الحروف',
        'description': 'أتممت تعلم جميع الحروف الأبجدية',
        'icon': '📚'
      },
      {
        'achievement_id': 'number_wizard',
        'title': 'ساحر الأرقام',
        'description': 'أتممت تعلم الأرقام من 1 إلى 10',
        'icon': '🔢'
      },
      {
        'achievement_id': 'shape_explorer',
        'title': 'مستكشف الأشكال',
        'description': 'تعرفت على جميع الأشكال الأساسية',
        'icon': '🔷'
      },
      {
        'achievement_id': 'daily_learner',
        'title': 'متعلم يومي',
        'description': 'تعلمت لمدة 7 أيام متتالية',
        'icon': '📅'
      },
      {
        'achievement_id': 'speed_learner',
        'title': 'متعلم سريع',
        'description': 'أكملت وحدة تعليمية في أقل من 10 دقائق',
        'icon': '⚡'
      },
      {
        'achievement_id': 'perfect_score',
        'title': 'النتيجة المثالية',
        'description': 'حصلت على 100% في وحدة تعليمية',
        'icon': '🏆'
      },
    ];

    for (final achievement in achievements) {
      await db.insert('achievements', achievement);
    }
  }

  // Learning Sessions Methods
  Future<int> insertLearningSession({
    required String moduleId,
    required DateTime sessionDate,
    required int durationMinutes,
    required int itemsCompleted,
    required double accuracyPercentage,
  }) async {
    return await database.insert('learning_sessions', {
      'module_id': moduleId,
      'session_date': sessionDate.toIso8601String(),
      'duration_minutes': durationMinutes,
      'items_completed': itemsCompleted,
      'accuracy_percentage': accuracyPercentage,
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Future<List<Map<String, dynamic>>> getLearningSessionsByModule(String moduleId) async {
    return await database.query(
      'learning_sessions',
      where: 'module_id = ?',
      whereArgs: [moduleId],
      orderBy: 'session_date DESC',
    );
  }

  Future<List<Map<String, dynamic>>> getRecentLearningSessions({int limit = 10}) async {
    return await database.query(
      'learning_sessions',
      orderBy: 'session_date DESC',
      limit: limit,
    );
  }

  // Daily Progress Methods
  Future<int> insertOrUpdateDailyProgress({
    required DateTime date,
    required int totalTimeMinutes,
    required List<String> modulesAccessed,
    required List<String> achievementsUnlocked,
    required int totalScore,
  }) async {
    final dateString = date.toIso8601String().split('T')[0]; // Get date only
    
    final existingProgress = await database.query(
      'daily_progress',
      where: 'date = ?',
      whereArgs: [dateString],
    );

    final data = {
      'date': dateString,
      'total_time_minutes': totalTimeMinutes,
      'modules_accessed': modulesAccessed.join(','),
      'achievements_unlocked': achievementsUnlocked.join(','),
      'total_score': totalScore,
      'created_at': DateTime.now().toIso8601String(),
    };

    if (existingProgress.isNotEmpty) {
      return await database.update(
        'daily_progress',
        data,
        where: 'date = ?',
        whereArgs: [dateString],
      );
    } else {
      return await database.insert('daily_progress', data);
    }
  }

  Future<List<Map<String, dynamic>>> getDailyProgressForPeriod({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    return await database.query(
      'daily_progress',
      where: 'date BETWEEN ? AND ?',
      whereArgs: [
        startDate.toIso8601String().split('T')[0],
        endDate.toIso8601String().split('T')[0],
      ],
      orderBy: 'date DESC',
    );
  }

  // User Actions Methods
  Future<int> logUserAction({
    required String actionType,
    String? moduleId,
    String? itemId,
    Map<String, dynamic>? additionalData,
  }) async {
    return await database.insert('user_actions', {
      'action_type': actionType,
      'module_id': moduleId,
      'item_id': itemId,
      'timestamp': DateTime.now().toIso8601String(),
      'additional_data': additionalData != null ? 
        additionalData.entries.map((e) => '${e.key}:${e.value}').join('|') : null,
    });
  }

  Future<List<Map<String, dynamic>>> getUserActionsByType(String actionType) async {
    return await database.query(
      'user_actions',
      where: 'action_type = ?',
      whereArgs: [actionType],
      orderBy: 'timestamp DESC',
    );
  }

  // Achievements Methods
  Future<int> unlockAchievement(String achievementId) async {
    return await database.update(
      'achievements',
      {
        'is_unlocked': 1,
        'unlocked_at': DateTime.now().toIso8601String(),
      },
      where: 'achievement_id = ?',
      whereArgs: [achievementId],
    );
  }

  Future<List<Map<String, dynamic>>> getUnlockedAchievements() async {
    return await database.query(
      'achievements',
      where: 'is_unlocked = ?',
      whereArgs: [1],
      orderBy: 'unlocked_at DESC',
    );
  }

  Future<List<Map<String, dynamic>>> getAllAchievements() async {
    return await database.query('achievements');
  }

  Future<bool> isAchievementUnlocked(String achievementId) async {
    final result = await database.query(
      'achievements',
      where: 'achievement_id = ? AND is_unlocked = ?',
      whereArgs: [achievementId, 1],
    );
    return result.isNotEmpty;
  }

  // Parent Reports Methods
  Future<int> generateParentReport({
    required DateTime reportDate,
    required String reportType,
    required Map<String, dynamic> reportData,
  }) async {
    return await database.insert('parent_reports', {
      'report_date': reportDate.toIso8601String().split('T')[0],
      'report_type': reportType,
      'report_data': reportData.entries.map((e) => '${e.key}:${e.value}').join('|'),
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Future<List<Map<String, dynamic>>> getParentReports({int limit = 30}) async {
    return await database.query(
      'parent_reports',
      orderBy: 'report_date DESC',
      limit: limit,
    );
  }

  // Analytics Methods
  Future<Map<String, dynamic>> getOverallStats() async {
    final totalSessions = await database.rawQuery('SELECT COUNT(*) as count FROM learning_sessions');
    final totalTimeResult = await database.rawQuery('SELECT SUM(duration_minutes) as total FROM learning_sessions');
    final unlockedAchievements = await database.rawQuery('SELECT COUNT(*) as count FROM achievements WHERE is_unlocked = 1');
    
    final totalSessionsCount = totalSessions.first['count'] as int;
    final totalTime = totalTimeResult.first['total'] as int? ?? 0;
    final achievementsCount = unlockedAchievements.first['count'] as int;

    return {
      'totalSessions': totalSessionsCount,
      'totalTimeMinutes': totalTime,
      'unlockedAchievements': achievementsCount,
      'averageSessionTime': totalSessionsCount > 0 ? totalTime / totalSessionsCount : 0,
    };
  }

  Future<List<Map<String, dynamic>>> getModuleStats() async {
    return await database.rawQuery('''
      SELECT 
        module_id,
        COUNT(*) as session_count,
        SUM(duration_minutes) as total_time,
        AVG(accuracy_percentage) as avg_accuracy,
        SUM(items_completed) as total_items
      FROM learning_sessions 
      GROUP BY module_id
      ORDER BY total_time DESC
    ''');
  }

  Future<List<Map<String, dynamic>>> getWeeklyProgress() async {
    final oneWeekAgo = DateTime.now().subtract(const Duration(days: 7));
    
    return await database.rawQuery('''
      SELECT 
        DATE(session_date) as date,
        SUM(duration_minutes) as daily_time,
        COUNT(*) as daily_sessions
      FROM learning_sessions 
      WHERE session_date >= ?
      GROUP BY DATE(session_date)
      ORDER BY date DESC
    ''', [oneWeekAgo.toIso8601String()]);
  }

  // Check and unlock achievements based on progress
  Future<List<String>> checkAndUnlockAchievements(String moduleId, LearningProgress progress) async {
    final unlockedAchievements = <String>[];

    // Check for first letter achievement
    if (moduleId == 'alphabet' && progress.completedItems.length == 1) {
      if (!await isAchievementUnlocked('first_letter')) {
        await unlockAchievement('first_letter');
        unlockedAchievements.add('first_letter');
      }
    }

    // Check for alphabet master achievement
    if (moduleId == 'alphabet' && progress.completionPercentage >= 100) {
      if (!await isAchievementUnlocked('alphabet_master')) {
        await unlockAchievement('alphabet_master');
        unlockedAchievements.add('alphabet_master');
      }
    }

    // Check for number wizard achievement
    if (moduleId == 'numbers' && progress.completionPercentage >= 100) {
      if (!await isAchievementUnlocked('number_wizard')) {
        await unlockAchievement('number_wizard');
        unlockedAchievements.add('number_wizard');
      }
    }

    // Check for shape explorer achievement
    if (moduleId == 'shapes' && progress.completionPercentage >= 100) {
      if (!await isAchievementUnlocked('shape_explorer')) {
        await unlockAchievement('shape_explorer');
        unlockedAchievements.add('shape_explorer');
      }
    }

    // Check for perfect score achievement
    if (progress.completionPercentage >= 100) {
      if (!await isAchievementUnlocked('perfect_score')) {
        await unlockAchievement('perfect_score');
        unlockedAchievements.add('perfect_score');
      }
    }

    return unlockedAchievements;
  }

  // Close database
  Future<void> close() async {
    await database.close();
  }
}