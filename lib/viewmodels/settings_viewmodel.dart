import 'package:flutter/foundation.dart';
import '../models/voice_range.dart';
import '../services/settings_service.dart';

/// ViewModel for the Settings screen
class SettingsViewModel extends ChangeNotifier {
  final SettingsService _settingsService;

  SettingsViewModel({
    required SettingsService settingsService,
  }) : _settingsService = settingsService;

  // Voice Range
  VoiceRange get voiceRange => _settingsService.getVoiceRange();

  Future<void> setVoiceRange(VoiceRange range) async {
    await _settingsService.setVoiceRange(range);
    notifyListeners();
  }

  // Audio Settings
  double get defaultVolume => _settingsService.getDefaultVolume();

  Future<void> setDefaultVolume(double volume) async {
    await _settingsService.setDefaultVolume(volume);
    notifyListeners();
  }

  double get defaultTempo => _settingsService.getDefaultTempo();

  Future<void> setDefaultTempo(double tempo) async {
    await _settingsService.setDefaultTempo(tempo);
    notifyListeners();
  }

  // UI Settings
  String get themeMode => _settingsService.getThemeMode();

  Future<void> setThemeMode(String mode) async {
    await _settingsService.setThemeMode(mode);
    notifyListeners();
  }

  bool get showKeyboard => _settingsService.getShowKeyboard();

  Future<void> setShowKeyboard(bool show) async {
    await _settingsService.setShowKeyboard(show);
    notifyListeners();
  }

  // Flow Settings
  bool get autoAdvanceFlow => _settingsService.getAutoAdvanceFlow();

  Future<void> setAutoAdvanceFlow(bool autoAdvance) async {
    await _settingsService.setAutoAdvanceFlow(autoAdvance);
    notifyListeners();
  }

  // Reset Settings
  Future<void> resetAllSettings() async {
    await _settingsService.clearAllSettings();
    notifyListeners();
  }

  /// Get tempo as percentage string
  String getTempoPercentage() {
    return '${(defaultTempo * 100).round()}%';
  }

  /// Get volume as percentage string
  String getVolumePercentage() {
    return '${(defaultVolume * 100).round()}%';
  }
}
