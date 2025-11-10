import 'package:shared_preferences/shared_preferences.dart';
import '../models/voice_range.dart';

/// Service for managing user settings and preferences
class SettingsService {
  static const String _keyVoiceRangeType = 'voice_range_type';
  static const String _keyVoiceRangeName = 'voice_range_name';
  static const String _keyVoiceRangeOffset = 'voice_range_offset';
  static const String _keyDefaultVolume = 'default_volume';
  static const String _keyDefaultTempo = 'default_tempo';
  static const String _keyThemeMode = 'theme_mode';
  static const String _keyShowKeyboard = 'show_keyboard';
  static const String _keyAutoAdvanceFlow = 'auto_advance_flow';

  SharedPreferences? _prefs;

  /// Initialize the settings service
  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
  }

  SharedPreferences get prefs {
    if (_prefs == null) {
      throw Exception('SettingsService not initialized. Call initialize() first.');
    }
    return _prefs!;
  }

  // Voice Range Settings

  /// Get the user's voice range
  VoiceRange getVoiceRange() {
    final typeName = prefs.getString(_keyVoiceRangeType);
    final name = prefs.getString(_keyVoiceRangeName);
    final offset = prefs.getInt(_keyVoiceRangeOffset);

    if (typeName == null || name == null || offset == null) {
      return VoiceRange.getDefault();
    }

    return VoiceRange(
      type: VoiceRangeType.values.firstWhere(
        (e) => e.name == typeName,
        orElse: () => VoiceRangeType.tenor,
      ),
      name: name,
      transposeOffset: offset,
    );
  }

  /// Set the user's voice range
  Future<void> setVoiceRange(VoiceRange range) async {
    await prefs.setString(_keyVoiceRangeType, range.type.name);
    await prefs.setString(_keyVoiceRangeName, range.name);
    await prefs.setInt(_keyVoiceRangeOffset, range.transposeOffset);
  }

  // Audio Settings

  /// Get default volume (0.0 to 1.0)
  double getDefaultVolume() {
    return prefs.getDouble(_keyDefaultVolume) ?? 0.8;
  }

  /// Set default volume
  Future<void> setDefaultVolume(double volume) async {
    if (volume < 0.0 || volume > 1.0) {
      throw ArgumentError('Volume must be between 0.0 and 1.0');
    }
    await prefs.setDouble(_keyDefaultVolume, volume);
  }

  /// Get default tempo (0.5 to 2.0)
  double getDefaultTempo() {
    return prefs.getDouble(_keyDefaultTempo) ?? 1.0;
  }

  /// Set default tempo
  Future<void> setDefaultTempo(double tempo) async {
    if (tempo < 0.25 || tempo > 2.0) {
      throw ArgumentError('Tempo must be between 0.25 and 2.0');
    }
    await prefs.setDouble(_keyDefaultTempo, tempo);
  }

  // UI Settings

  /// Get theme mode (light, dark, system)
  String getThemeMode() {
    return prefs.getString(_keyThemeMode) ?? 'system';
  }

  /// Set theme mode
  Future<void> setThemeMode(String mode) async {
    if (!['light', 'dark', 'system'].contains(mode)) {
      throw ArgumentError('Invalid theme mode');
    }
    await prefs.setString(_keyThemeMode, mode);
  }

  /// Get whether to show keyboard by default
  bool getShowKeyboard() {
    return prefs.getBool(_keyShowKeyboard) ?? true;
  }

  /// Set whether to show keyboard by default
  Future<void> setShowKeyboard(bool show) async {
    await prefs.setBool(_keyShowKeyboard, show);
  }

  // Flow Settings

  /// Get whether to auto-advance in flows
  bool getAutoAdvanceFlow() {
    return prefs.getBool(_keyAutoAdvanceFlow) ?? true;
  }

  /// Set whether to auto-advance in flows
  Future<void> setAutoAdvanceFlow(bool autoAdvance) async {
    await prefs.setBool(_keyAutoAdvanceFlow, autoAdvance);
  }

  /// Clear all settings (reset to defaults)
  Future<void> clearAllSettings() async {
    await prefs.clear();
  }
}
