import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/exercise.dart';

/// Repository for managing vocal exercises
class ExerciseRepository {
  List<Exercise>? _cachedExercises;

  /// Load all exercises from assets
  Future<List<Exercise>> getAllExercises() async {
    if (_cachedExercises != null) {
      return _cachedExercises!;
    }

    try {
      // Load the exercises JSON file from assets
      final jsonString =
          await rootBundle.loadString('assets/midi/exercises.json');
      final List<dynamic> jsonList = json.decode(jsonString);

      _cachedExercises =
          jsonList.map((json) => Exercise.fromJson(json)).toList();

      return _cachedExercises!;
    } catch (e) {
      // If file doesn't exist or is malformed, return sample exercises
      return _getSampleExercises();
    }
  }

  /// Get an exercise by ID
  Future<Exercise?> getExerciseById(String id) async {
    final exercises = await getAllExercises();
    try {
      return exercises.firstWhere((ex) => ex.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get exercises by category
  Future<List<Exercise>> getExercisesByCategory(
      ExerciseCategory category) async {
    final exercises = await getAllExercises();
    return exercises.where((ex) => ex.category == category).toList();
  }

  /// Get exercises by difficulty
  Future<List<Exercise>> getExercisesByDifficulty(
      ExerciseDifficulty difficulty) async {
    final exercises = await getAllExercises();
    return exercises.where((ex) => ex.difficulty == difficulty).toList();
  }

  /// Search exercises by name or description
  Future<List<Exercise>> searchExercises(String query) async {
    final exercises = await getAllExercises();
    final lowerQuery = query.toLowerCase();

    return exercises.where((ex) {
      return ex.name.toLowerCase().contains(lowerQuery) ||
          ex.description.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  /// Clear the cache (useful for refreshing data)
  void clearCache() {
    _cachedExercises = null;
  }

  /// Get sample exercises (used when no exercises.json exists)
  List<Exercise> _getSampleExercises() {
    return [
      const Exercise(
        id: 'warmup_1',
        name: 'Lip Trill Warmup',
        description: 'Gentle lip trills to warm up the voice',
        instructions:
            'Relax your lips and blow air through them to create a "brrrr" sound. Follow the ascending and descending scale.',
        midiFilePath: 'assets/midi/warmup_lip_trill.mid',
        durationSeconds: 120,
        difficulty: ExerciseDifficulty.beginner,
        category: ExerciseCategory.warmup,
        defaultTempo: 80,
        defaultKey: 0,
      ),
      const Exercise(
        id: 'scales_1',
        name: 'Major Scale',
        description: 'Basic major scale exercise',
        instructions:
            'Sing "Ah" on each note of the ascending and descending C major scale. Focus on maintaining consistent tone.',
        midiFilePath: 'assets/midi/scale_major.mid',
        durationSeconds: 90,
        difficulty: ExerciseDifficulty.beginner,
        category: ExerciseCategory.scales,
        defaultTempo: 100,
        defaultKey: 0,
      ),
      const Exercise(
        id: 'breathing_1',
        name: 'Breath Control',
        description: 'Sustained note breathing exercise',
        instructions:
            'Take a deep breath and sustain the note for as long as possible. Focus on steady airflow.',
        midiFilePath: 'assets/midi/breathing_sustained.mid',
        durationSeconds: 180,
        difficulty: ExerciseDifficulty.intermediate,
        category: ExerciseCategory.breathing,
        defaultTempo: 60,
        defaultKey: 0,
      ),
      const Exercise(
        id: 'intervals_1',
        name: 'Perfect Fifths',
        description: 'Practice singing perfect fifth intervals',
        instructions:
            'Sing each pair of notes, focusing on accurate pitch jumps. Use "Ah" or "Oh" vowel sounds.',
        midiFilePath: 'assets/midi/intervals_fifths.mid',
        durationSeconds: 150,
        difficulty: ExerciseDifficulty.intermediate,
        category: ExerciseCategory.intervals,
        defaultTempo: 90,
        defaultKey: 0,
      ),
      const Exercise(
        id: 'agility_1',
        name: 'Fast Runs',
        description: 'Rapid scale passages for vocal agility',
        instructions:
            'Sing rapid ascending and descending runs. Use light articulation like "La-la-la".',
        midiFilePath: 'assets/midi/agility_runs.mid',
        durationSeconds: 120,
        difficulty: ExerciseDifficulty.advanced,
        category: ExerciseCategory.agility,
        defaultTempo: 120,
        defaultKey: 0,
      ),
    ];
  }
}
