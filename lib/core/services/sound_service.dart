import 'package:get/get.dart';
import 'package:audioplayers/audioplayers.dart';
import 'storage_service.dart';

class SoundService extends GetxService {
  late AudioPlayer _player;
  late AudioPlayer _backgroundPlayer;
  
  final RxBool _isSoundEnabled = true.obs;
  final RxBool _isMusicEnabled = true.obs;
  final RxDouble _soundVolume = 0.8.obs;
  final RxDouble _musicVolume = 0.4.obs;

  bool get isSoundEnabled => _isSoundEnabled.value;
  bool get isMusicEnabled => _isMusicEnabled.value;
  double get soundVolume => _soundVolume.value;
  double get musicVolume => _musicVolume.value;

  @override
  void onInit() {
    super.onInit();
    _initializePlayers();
    _loadSettings();
  }

  void _initializePlayers() {
    _player = AudioPlayer();
    _backgroundPlayer = AudioPlayer();
    
    // Set up background music to loop
    _backgroundPlayer.setReleaseMode(ReleaseMode.loop);
  }

  void _loadSettings() {
    final storageService = Get.find<StorageService>();
    final settings = storageService.getUserSettings();
    
    _isSoundEnabled.value = settings.soundEnabled;
    _isMusicEnabled.value = settings.musicEnabled;
    _soundVolume.value = settings.soundVolume;
    _musicVolume.value = settings.soundVolume * 0.5; // Music quieter than sound effects
  }

  // Sound Effects Methods
  Future<void> playButtonClick() async {
    if (!_isSoundEnabled.value) return;
    await _playSound('sounds/button_click.mp3');
  }

  Future<void> playSuccess() async {
    if (!_isSoundEnabled.value) return;
    await _playSound('sounds/success.mp3');
  }

  Future<void> playError() async {
    if (!_isSoundEnabled.value) return;
    await _playSound('sounds/error.mp3');
  }

  Future<void> playLetterSound(String letter) async {
    if (!_isSoundEnabled.value) return;
    await _playSound('sounds/letters/$letter.mp3');
  }

  Future<void> playNumberSound(int number) async {
    if (!_isSoundEnabled.value) return;
    await _playSound('sounds/numbers/$number.mp3');
  }

  Future<void> playWordSound(String word) async {
    if (!_isSoundEnabled.value) return;
    await _playSound('sounds/words/$word.mp3');
  }

  Future<void> playShapeSound(String shape) async {
    if (!_isSoundEnabled.value) return;
    await _playSound('sounds/shapes/$shape.mp3');
  }

  Future<void> playColorSound(String color) async {
    if (!_isSoundEnabled.value) return;
    await _playSound('sounds/colors/$color.mp3');
  }

  Future<void> playAchievementUnlocked() async {
    if (!_isSoundEnabled.value) return;
    await _playSound('sounds/achievement_unlocked.mp3');
  }

  Future<void> playCheer() async {
    if (!_isSoundEnabled.value) return;
    await _playSound('sounds/cheer.mp3');
  }

  Future<void> playWhoosh() async {
    if (!_isSoundEnabled.value) return;
    await _playSound('sounds/whoosh.mp3');
  }

  Future<void> playPop() async {
    if (!_isSoundEnabled.value) return;
    await _playSound('sounds/pop.mp3');
  }

  Future<void> playMagic() async {
    if (!_isSoundEnabled.value) return;
    await _playSound('sounds/magic.mp3');
  }

  // Background Music Methods
  Future<void> playBackgroundMusic() async {
    if (!_isMusicEnabled.value) return;
    try {
      await _backgroundPlayer.play(AssetSource('sounds/background_music.mp3'));
      await _backgroundPlayer.setVolume(_musicVolume.value);
    } catch (e) {
      print('Error playing background music: $e');
    }
  }

  Future<void> stopBackgroundMusic() async {
    await _backgroundPlayer.stop();
  }

  Future<void> pauseBackgroundMusic() async {
    await _backgroundPlayer.pause();
  }

  Future<void> resumeBackgroundMusic() async {
    if (_isMusicEnabled.value) {
      await _backgroundPlayer.resume();
    }
  }

  // Private helper method
  Future<void> _playSound(String soundPath) async {
    try {
      await _player.play(AssetSource(soundPath));
      await _player.setVolume(_soundVolume.value);
    } catch (e) {
      print('Error playing sound $soundPath: $e');
    }
  }

  // Settings Methods
  void toggleSound() {
    _isSoundEnabled.value = !_isSoundEnabled.value;
    _saveSettings();
    
    if (!_isSoundEnabled.value) {
      _player.stop();
    }
  }

  void toggleMusic() {
    _isMusicEnabled.value = !_isMusicEnabled.value;
    _saveSettings();
    
    if (_isMusicEnabled.value) {
      playBackgroundMusic();
    } else {
      stopBackgroundMusic();
    }
  }

  void setSoundVolume(double volume) {
    _soundVolume.value = volume.clamp(0.0, 1.0);
    _saveSettings();
  }

  void setMusicVolume(double volume) {
    _musicVolume.value = volume.clamp(0.0, 1.0);
    _backgroundPlayer.setVolume(_musicVolume.value);
    _saveSettings();
  }

  void _saveSettings() {
    final storageService = Get.find<StorageService>();
    final settings = storageService.getUserSettings();
    
    settings.soundEnabled = _isSoundEnabled.value;
    settings.musicEnabled = _isMusicEnabled.value;
    settings.soundVolume = _soundVolume.value;
    
    storageService.saveUserSettings(settings);
  }

  // Character Voice Methods
  Future<void> playCharacterGreeting(String character) async {
    if (!_isSoundEnabled.value) return;
    await _playSound('sounds/characters/${character}_greeting.mp3');
  }

  Future<void> playCharacterEncouragement(String character) async {
    if (!_isSoundEnabled.value) return;
    await _playSound('sounds/characters/${character}_encouragement.mp3');
  }

  Future<void> playCharacterCelebration(String character) async {
    if (!_isSoundEnabled.value) return;
    await _playSound('sounds/characters/${character}_celebration.mp3');
  }

  // Interactive Sound Methods
  Future<void> playCountingSound(int count) async {
    if (!_isSoundEnabled.value) return;
    
    // Play counting sounds sequentially
    for (int i = 1; i <= count; i++) {
      await _playSound('sounds/counting/$i.mp3');
      await Future.delayed(const Duration(milliseconds: 500));
    }
  }

  Future<void> playAlphabetSong() async {
    if (!_isSoundEnabled.value) return;
    await _playSound('sounds/songs/alphabet_song.mp3');
  }

  Future<void> playNumbersSong() async {
    if (!_isSoundEnabled.value) return;
    await _playSound('sounds/songs/numbers_song.mp3');
  }

  Future<void> playShapesSong() async {
    if (!_isSoundEnabled.value) return;
    await _playSound('sounds/songs/shapes_song.mp3');
  }

  // Cleanup
  @override
  void onClose() {
    _player.dispose();
    _backgroundPlayer.dispose();
    super.onClose();
  }
}