import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/flow.dart';

/// Repository for managing vocal exercise flows
class FlowRepository {
  List<Flow>? _cachedFlows;

  /// Load all flows from assets
  Future<List<Flow>> getAllFlows() async {
    if (_cachedFlows != null) {
      return _cachedFlows!;
    }

    try {
      // Load the flows JSON file from assets
      final jsonString =
          await rootBundle.loadString('assets/midi/flows.json');
      final List<dynamic> jsonList = json.decode(jsonString);

      _cachedFlows = jsonList.map((json) => Flow.fromJson(json)).toList();

      return _cachedFlows!;
    } catch (e) {
      // If file doesn't exist or is malformed, return sample flows
      return _getSampleFlows();
    }
  }

  /// Get a flow by ID
  Future<Flow?> getFlowById(String id) async {
    final flows = await getAllFlows();
    try {
      return flows.firstWhere((flow) => flow.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get flows by difficulty
  Future<List<Flow>> getFlowsByDifficulty(
      ExerciseDifficulty difficulty) async {
    final flows = await getAllFlows();
    return flows.where((flow) => flow.difficulty == difficulty).toList();
  }

  /// Search flows by name or description
  Future<List<Flow>> searchFlows(String query) async {
    final flows = await getAllFlows();
    final lowerQuery = query.toLowerCase();

    return flows.where((flow) {
      return flow.name.toLowerCase().contains(lowerQuery) ||
          flow.description.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  /// Clear the cache
  void clearCache() {
    _cachedFlows = null;
  }

  /// Get sample flows (used when no flows.json exists)
  List<Flow> _getSampleFlows() {
    return [
      const Flow(
        id: 'flow_beginner_1',
        name: 'Beginner Morning Routine',
        description:
            'A gentle 10-minute morning warmup routine for beginners',
        exerciseIds: ['warmup_1', 'breathing_1', 'scales_1'],
        estimatedDurationMinutes: 10,
        difficulty: ExerciseDifficulty.beginner,
      ),
      const Flow(
        id: 'flow_intermediate_1',
        name: 'Intermediate Practice Session',
        description:
            'Comprehensive 20-minute practice for intermediate singers',
        exerciseIds: ['warmup_1', 'scales_1', 'intervals_1', 'breathing_1'],
        estimatedDurationMinutes: 20,
        difficulty: ExerciseDifficulty.intermediate,
      ),
      const Flow(
        id: 'flow_advanced_1',
        name: 'Advanced Vocal Workout',
        description:
            'Intensive 30-minute session for advanced vocalists',
        exerciseIds: [
          'warmup_1',
          'breathing_1',
          'scales_1',
          'intervals_1',
          'agility_1'
        ],
        estimatedDurationMinutes: 30,
        difficulty: ExerciseDifficulty.advanced,
      ),
      const Flow(
        id: 'flow_quick_1',
        name: 'Quick 5-Minute Warmup',
        description: 'Fast warmup for when you\'re short on time',
        exerciseIds: ['warmup_1'],
        estimatedDurationMinutes: 5,
        difficulty: ExerciseDifficulty.beginner,
      ),
    ];
  }
}
