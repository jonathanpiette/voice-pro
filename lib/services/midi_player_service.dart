import 'dart:async';
import 'package:flutter/services.dart';
import 'package:flutter_midi_pro/flutter_midi_pro.dart';

/// Playback state of the MIDI player
enum PlaybackState {
  stopped,
  playing,
  paused,
}

/// Service for playing MIDI files with control over tempo, transpose, and volume
class MidiPlayerService {
  final _midiPro = MidiPro();

  PlaybackState _state = PlaybackState.stopped;
  String? _currentMidiPath;
  double _tempo = 1.0; // 1.0 = 100%, 0.5 = 50%, etc.
  int _transpose = 0; // Semitones to transpose
  double _volume = 0.8; // 0.0 to 1.0

  final _stateController = StreamController<PlaybackState>.broadcast();
  final _positionController = StreamController<Duration>.broadcast();

  Stream<PlaybackState> get stateStream => _stateController.stream;
  Stream<Duration> get positionStream => _positionController.stream;

  PlaybackState get state => _state;
  double get tempo => _tempo;
  int get transpose => _transpose;
  double get volume => _volume;

  /// Initialize the MIDI player with a SoundFont file
  Future<void> initialize(String soundFontPath) async {
    try {
      // Load the SoundFont asset
      final sf2Data = await rootBundle.load(soundFontPath);
      final bytes = sf2Data.buffer.asUint8List();

      // Initialize the MIDI player with the SoundFont
      await _midiPro.loadSoundfont(
        sf2Path: soundFontPath,
        sf2Bytes: bytes,
      );

      // Set initial volume
      await _midiPro.setVolume(_volume);
    } catch (e) {
      throw Exception('Failed to initialize MIDI player: $e');
    }
  }

  /// Load a MIDI file
  Future<void> loadMidi(String midiFilePath) async {
    try {
      _currentMidiPath = midiFilePath;

      // Load MIDI file from assets
      final midiData = await rootBundle.load(midiFilePath);
      final bytes = midiData.buffer.asUint8List();

      await _midiPro.loadMidi(
        midiBytes: bytes,
        midiPath: midiFilePath,
      );
    } catch (e) {
      throw Exception('Failed to load MIDI file: $e');
    }
  }

  /// Start or resume playback
  Future<void> play() async {
    if (_currentMidiPath == null) {
      throw Exception('No MIDI file loaded');
    }

    try {
      await _midiPro.play();
      _state = PlaybackState.playing;
      _stateController.add(_state);
    } catch (e) {
      throw Exception('Failed to play MIDI: $e');
    }
  }

  /// Pause playback
  Future<void> pause() async {
    try {
      await _midiPro.pause();
      _state = PlaybackState.paused;
      _stateController.add(_state);
    } catch (e) {
      throw Exception('Failed to pause MIDI: $e');
    }
  }

  /// Stop playback
  Future<void> stop() async {
    try {
      await _midiPro.stop();
      _state = PlaybackState.stopped;
      _stateController.add(_state);
    } catch (e) {
      throw Exception('Failed to stop MIDI: $e');
    }
  }

  /// Set playback tempo (speed)
  /// [tempo] 0.5 = 50%, 1.0 = 100%, 2.0 = 200%
  Future<void> setTempo(double tempo) async {
    if (tempo < 0.25 || tempo > 2.0) {
      throw ArgumentError('Tempo must be between 0.25 and 2.0');
    }

    try {
      _tempo = tempo;
      // Note: flutter_midi_pro might not support tempo directly
      // Implementation would depend on the actual plugin API
      // This is a placeholder for the intended functionality
    } catch (e) {
      throw Exception('Failed to set tempo: $e');
    }
  }

  /// Set transpose offset in semitones
  /// [semitones] -12 to +12 (one octave down to one octave up)
  Future<void> setTranspose(int semitones) async {
    if (semitones < -24 || semitones > 24) {
      throw ArgumentError('Transpose must be between -24 and +24 semitones');
    }

    try {
      _transpose = semitones;
      // Note: Implementation depends on flutter_midi_pro API
      // May need to reload the MIDI with transposition applied
    } catch (e) {
      throw Exception('Failed to set transpose: $e');
    }
  }

  /// Set volume level
  /// [volume] 0.0 (silent) to 1.0 (max)
  Future<void> setVolume(double volume) async {
    if (volume < 0.0 || volume > 1.0) {
      throw ArgumentError('Volume must be between 0.0 and 1.0');
    }

    try {
      _volume = volume;
      await _midiPro.setVolume(volume);
    } catch (e) {
      throw Exception('Failed to set volume: $e');
    }
  }

  /// Get current playback position
  Future<Duration> getPosition() async {
    // This would depend on flutter_midi_pro API
    // Placeholder implementation
    return Duration.zero;
  }

  /// Get total duration of the loaded MIDI
  Future<Duration> getDuration() async {
    // This would depend on flutter_midi_pro API
    // Placeholder implementation
    return Duration.zero;
  }

  /// Seek to a specific position
  Future<void> seekTo(Duration position) async {
    try {
      // Implementation depends on flutter_midi_pro API
    } catch (e) {
      throw Exception('Failed to seek: $e');
    }
  }

  /// Dispose resources
  void dispose() {
    _midiPro.dispose();
    _stateController.close();
    _positionController.close();
  }
}
