import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/exercise.dart';
import '../models/session.dart';
import '../services/midi_player_service.dart';
import '../services/settings_service.dart';
import '../data/history_database.dart';

/// ViewModel for the Exercise Player screen
class PlayerViewModel extends ChangeNotifier {
  final MidiPlayerService _midiPlayer;
  final SettingsService _settingsService;
  final HistoryDatabase _historyDatabase;

  Exercise? _currentExercise;
  DateTime? _sessionStartTime;
  bool _isInitialized = false;

  PlayerViewModel({
    required MidiPlayerService midiPlayer,
    required SettingsService settingsService,
    required HistoryDatabase historyDatabase,
  })  : _midiPlayer = midiPlayer,
        _settingsService = settingsService,
        _historyDatabase = historyDatabase {
    // Listen to playback state changes
    _midiPlayer.stateStream.listen((state) {
      notifyListeners();
    });
  }

  Exercise? get currentExercise => _currentExercise;
  PlaybackState get playbackState => _midiPlayer.state;
  double get tempo => _midiPlayer.tempo;
  int get transpose => _midiPlayer.transpose;
  double get volume => _midiPlayer.volume;
  bool get isInitialized => _isInitialized;

  /// Initialize the MIDI player with the default SoundFont
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      await _midiPlayer.initialize('assets/soundfonts/default.sf2');
      _isInitialized = true;
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to initialize MIDI player: $e');
      rethrow;
    }
  }

  /// Load an exercise and prepare for playback
  Future<void> loadExercise(Exercise exercise) async {
    _currentExercise = exercise;

    // Load user settings
    final voiceRange = _settingsService.getVoiceRange();
    final defaultVolume = _settingsService.getDefaultVolume();
    final defaultTempo = _settingsService.getDefaultTempo();

    // Apply settings
    await _midiPlayer.setVolume(defaultVolume);
    await _midiPlayer.setTempo(defaultTempo);
    await _midiPlayer.setTranspose(voiceRange.transposeOffset);

    // Load the MIDI file
    await _midiPlayer.loadMidi(exercise.midiFilePath);

    notifyListeners();
  }

  /// Start or resume playback
  Future<void> play() async {
    if (_currentExercise == null) return;

    // Record session start time on first play
    if (_sessionStartTime == null) {
      _sessionStartTime = DateTime.now();
    }

    await _midiPlayer.play();
    notifyListeners();
  }

  /// Pause playback
  Future<void> pause() async {
    await _midiPlayer.pause();
    notifyListeners();
  }

  /// Stop playback and save session
  Future<void> stop() async {
    await _midiPlayer.stop();

    // Save session to history
    if (_sessionStartTime != null && _currentExercise != null) {
      await _saveSession();
    }

    _sessionStartTime = null;
    notifyListeners();
  }

  /// Set playback tempo
  Future<void> setTempo(double tempo) async {
    await _midiPlayer.setTempo(tempo);
    notifyListeners();
  }

  /// Set transpose offset
  Future<void> setTranspose(int semitones) async {
    await _midiPlayer.setTranspose(semitones);
    notifyListeners();
  }

  /// Set volume
  Future<void> setVolume(double volume) async {
    await _midiPlayer.setVolume(volume);
    notifyListeners();
  }

  /// Save the current session to history
  Future<void> _saveSession() async {
    if (_currentExercise == null || _sessionStartTime == null) return;

    final session = Session(
      id: const Uuid().v4(),
      startTime: _sessionStartTime!,
      endTime: DateTime.now(),
      type: SessionType.exercise,
      contentId: _currentExercise!.id,
      contentName: _currentExercise!.name,
      tempo: (_midiPlayer.tempo * 100).round(),
      transposeOffset: _midiPlayer.transpose,
      volume: _midiPlayer.volume,
    );

    await _historyDatabase.insertSession(session);
  }

  @override
  void dispose() {
    // Don't dispose the MIDI player here as it might be shared
    super.dispose();
  }
}
