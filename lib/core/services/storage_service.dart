import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/learning_progress.dart';

class StorageService extends GetxService {
  late Box<LearningProgress> _progressBox;
  late Box<UserSettings> _settingsBox;
  late Box<AlphabetItem> _alphabetBox;
  late Box<NumberItem> _numbersBox;
  late Box<ShapeItem> _shapesBox;
  late SharedPreferences _prefs;

  // Initialize all storage services
  Future<StorageService> init() async {
    // Initialize SharedPreferences
    _prefs = Get.find<SharedPreferences>();
    
    // Open Hive boxes
    _progressBox = await Hive.openBox<LearningProgress>('learning_progress');
    _settingsBox = await Hive.openBox<UserSettings>('user_settings');
    _alphabetBox = await Hive.openBox<AlphabetItem>('alphabet_items');
    _numbersBox = await Hive.openBox<NumberItem>('number_items');
    _shapesBox = await Hive.openBox<ShapeItem>('shape_items');
    
    // Initialize default data if boxes are empty
    await _initializeDefaultData();
    
    return this;
  }

  // Initialize default learning data
  Future<void> _initializeDefaultData() async {
    // Initialize alphabet data
    if (_alphabetBox.isEmpty) {
      await _initializeAlphabetData();
    }
    
    // Initialize numbers data
    if (_numbersBox.isEmpty) {
      await _initializeNumbersData();
    }
    
    // Initialize shapes data
    if (_shapesBox.isEmpty) {
      await _initializeShapesData();
    }
    
    // Initialize default settings
    if (_settingsBox.isEmpty) {
      await _initializeDefaultSettings();
    }
  }

  // Initialize alphabet learning data
  Future<void> _initializeAlphabetData() async {
    final alphabetData = [
      {'letter': 'أ', 'word': 'أسد', 'emoji': '🦁'},
      {'letter': 'ب', 'word': 'بطة', 'emoji': '🦆'},
      {'letter': 'ت', 'word': 'تفاحة', 'emoji': '🍎'},
      {'letter': 'ث', 'word': 'ثعلب', 'emoji': '🦊'},
      {'letter': 'ج', 'word': 'جمل', 'emoji': '🐪'},
      {'letter': 'ح', 'word': 'حصان', 'emoji': '🐎'},
      {'letter': 'خ', 'word': 'خروف', 'emoji': '🐑'},
      {'letter': 'د', 'word': 'دب', 'emoji': '🐻'},
      {'letter': 'ذ', 'word': 'ذئب', 'emoji': '🐺'},
      {'letter': 'ر', 'word': 'رقبة', 'emoji': '🦒'},
      {'letter': 'ز', 'word': 'زرافة', 'emoji': '🦒'},
      {'letter': 'س', 'word': 'سمكة', 'emoji': '🐠'},
      {'letter': 'ش', 'word': 'شمس', 'emoji': '☀️'},
      {'letter': 'ص', 'word': 'صقر', 'emoji': '🦅'},
      {'letter': 'ض', 'word': 'ضفدع', 'emoji': '🐸'},
      {'letter': 'ط', 'word': 'طائر', 'emoji': '🐦'},
      {'letter': 'ظ', 'word': 'ظبي', 'emoji': '🦌'},
      {'letter': 'ع', 'word': 'عصفور', 'emoji': '🐦'},
      {'letter': 'غ', 'word': 'غزال', 'emoji': '🦌'},
      {'letter': 'ف', 'word': 'فيل', 'emoji': '🐘'},
      {'letter': 'ق', 'word': 'قرد', 'emoji': '🐵'},
      {'letter': 'ك', 'word': 'كلب', 'emoji': '🐕'},
      {'letter': 'ل', 'word': 'لسان', 'emoji': '👅'},
      {'letter': 'م', 'word': 'موز', 'emoji': '🍌'},
      {'letter': 'ن', 'word': 'نحلة', 'emoji': '🐝'},
      {'letter': 'ه', 'word': 'هدهد', 'emoji': '🐦'},
      {'letter': 'و', 'word': 'وردة', 'emoji': '🌹'},
      {'letter': 'ي', 'word': 'يد', 'emoji': '✋'},
    ];

    for (int i = 0; i < alphabetData.length; i++) {
      final item = AlphabetItem(
        letter: alphabetData[i]['letter']!,
        word: alphabetData[i]['word']!,
        emoji: alphabetData[i]['emoji']!,
      );
      await _alphabetBox.put(i, item);
    }
  }

  // Initialize numbers learning data
  Future<void> _initializeNumbersData() async {
    final numbersData = [
      {'number': 0, 'word': 'صفر', 'items': <String>[]},
      {'number': 1, 'word': 'واحد', 'items': ['🎈']},
      {'number': 2, 'word': 'اثنان', 'items': ['🍎', '🍎']},
      {'number': 3, 'word': 'ثلاثة', 'items': ['⭐', '⭐', '⭐']},
      {'number': 4, 'word': 'أربعة', 'items': ['🌸', '🌸', '🌸', '🌸']},
      {'number': 5, 'word': 'خمسة', 'items': ['🍊', '🍊', '🍊', '🍊', '🍊']},
      {'number': 6, 'word': 'ستة', 'items': ['🦋', '🦋', '🦋', '🦋', '🦋', '🦋']},
      {'number': 7, 'word': 'سبعة', 'items': ['🌺', '🌺', '🌺', '🌺', '🌺', '🌺', '🌺']},
      {'number': 8, 'word': 'ثمانية', 'items': ['🍓', '🍓', '🍓', '🍓', '🍓', '🍓', '🍓', '🍓']},
      {'number': 9, 'word': 'تسعة', 'items': ['🎾', '🎾', '🎾', '🎾', '🎾', '🎾', '🎾', '🎾', '🎾']},
      {'number': 10, 'word': 'عشرة', 'items': ['🎁', '🎁', '🎁', '🎁', '🎁', '🎁', '🎁', '🎁', '🎁', '🎁']},
    ];

    for (int i = 0; i < numbersData.length; i++) {
      final item = NumberItem(
        number: numbersData[i]['number'] as int,
        word: numbersData[i]['word'] as String,
        visualItems: List<String>.from(numbersData[i]['items'] as List),
      );
      await _numbersBox.put(i, item);
    }
  }

  // Initialize shapes learning data
  Future<void> _initializeShapesData() async {
    final shapesData = [
      {'name': 'دائرة', 'color': '#FF6B6B', 'description': 'شكل مستدير بدون زوايا'},
      {'name': 'مربع', 'color': '#4ECDC4', 'description': 'شكل له أربع زوايا متساوية'},
      {'name': 'مثلث', 'color': '#45B7D1', 'description': 'شكل له ثلاث زوايا'},
      {'name': 'مستطيل', 'color': '#96CEB4', 'description': 'شكل له أربع زوايا وضلعان طويلان'},
      {'name': 'نجمة', 'color': '#FFEAA7', 'description': 'شكل له عدة رؤوس مدببة'},
      {'name': 'قلب', 'color': '#FD79A8', 'description': 'شكل القلب الجميل'},
    ];

    for (int i = 0; i < shapesData.length; i++) {
      final item = ShapeItem(
        name: shapesData[i]['name']!,
        svgPath: 'assets/shapes/shape_$i.svg',
        color: shapesData[i]['color']!,
        description: shapesData[i]['description']!,
      );
      await _shapesBox.put(i, item);
    }
  }

  // Initialize default user settings
  Future<void> _initializeDefaultSettings() async {
    final settings = UserSettings(
      lastParentAccess: DateTime.now(),
    );
    await _settingsBox.put('main', settings);
  }

  // Learning Progress Methods
  Future<void> saveLearningProgress(LearningProgress progress) async {
    await _progressBox.put(progress.moduleId, progress);
  }

  LearningProgress? getLearningProgress(String moduleId) {
    return _progressBox.get(moduleId);
  }

  List<LearningProgress> getAllLearningProgress() {
    return _progressBox.values.toList();
  }

  Future<void> updateModuleProgress(String moduleId, String itemId) async {
    var progress = getLearningProgress(moduleId);
    if (progress == null) {
      // Create new progress if it doesn't exist
      progress = LearningProgress(
        moduleId: moduleId,
        moduleName: _getModuleName(moduleId),
        lastAccessed: DateTime.now(),
        totalItems: _getTotalItemsForModule(moduleId),
      );
    }
    
    progress.addCompletedItem(itemId);
    await saveLearningProgress(progress);
  }

  // User Settings Methods
  Future<void> saveUserSettings(UserSettings settings) async {
    await _settingsBox.put('main', settings);
  }

  UserSettings getUserSettings() {
    return _settingsBox.get('main') ?? UserSettings(lastParentAccess: DateTime.now());
  }

  // Alphabet Methods
  List<AlphabetItem> getAllAlphabetItems() {
    return _alphabetBox.values.toList();
  }

  AlphabetItem? getAlphabetItem(int index) {
    return _alphabetBox.get(index);
  }

  // Numbers Methods
  List<NumberItem> getAllNumberItems() {
    return _numbersBox.values.toList();
  }

  NumberItem? getNumberItem(int index) {
    return _numbersBox.get(index);
  }

  // Shapes Methods
  List<ShapeItem> getAllShapeItems() {
    return _shapesBox.values.toList();
  }

  ShapeItem? getShapeItem(int index) {
    return _shapesBox.get(index);
  }

  // SharedPreferences Methods
  Future<void> setBool(String key, bool value) async {
    await _prefs.setBool(key, value);
  }

  bool getBool(String key, {bool defaultValue = false}) {
    return _prefs.getBool(key) ?? defaultValue;
  }

  Future<void> setString(String key, String value) async {
    await _prefs.setString(key, value);
  }

  String getString(String key, {String defaultValue = ''}) {
    return _prefs.getString(key) ?? defaultValue;
  }

  Future<void> setInt(String key, int value) async {
    await _prefs.setInt(key, value);
  }

  int getInt(String key, {int defaultValue = 0}) {
    return _prefs.getInt(key) ?? defaultValue;
  }

  Future<void> setDouble(String key, double value) async {
    await _prefs.setDouble(key, value);
  }

  double getDouble(String key, {double defaultValue = 0.0}) {
    return _prefs.getDouble(key) ?? defaultValue;
  }

  // Helper Methods
  String _getModuleName(String moduleId) {
    switch (moduleId) {
      case 'alphabet':
        return 'الحروف الأبجدية';
      case 'numbers':
        return 'الأرقام';
      case 'shapes':
        return 'الأشكال';
      case 'colors':
        return 'الألوان';
      case 'music':
        return 'الموسيقى';
      case 'games':
        return 'الألعاب';
      default:
        return 'وحدة غير معروفة';
    }
  }

  int _getTotalItemsForModule(String moduleId) {
    switch (moduleId) {
      case 'alphabet':
        return _alphabetBox.length;
      case 'numbers':
        return _numbersBox.length;
      case 'shapes':
        return _shapesBox.length;
      default:
        return 0;
    }
  }

  // Clear all data (for testing/reset)
  Future<void> clearAllData() async {
    await _progressBox.clear();
    await _settingsBox.clear();
    await _alphabetBox.clear();
    await _numbersBox.clear();
    await _shapesBox.clear();
    await _prefs.clear();
    
    // Re-initialize default data
    await _initializeDefaultData();
  }
}