import 'package:flutter/foundation.dart';
import '../models/exercise.dart';
import '../models/flow.dart';
import '../repositories/exercise_repository.dart';
import '../repositories/flow_repository.dart';

/// ViewModel for the Home screen
class HomeViewModel extends ChangeNotifier {
  final ExerciseRepository _exerciseRepository;
  final FlowRepository _flowRepository;

  HomeViewModel({
    required ExerciseRepository exerciseRepository,
    required FlowRepository flowRepository,
  })  : _exerciseRepository = exerciseRepository,
        _flowRepository = flowRepository;

  List<Exercise> _exercises = [];
  List<Flow> _flows = [];
  bool _isLoading = false;
  String? _error;
  String _searchQuery = '';

  List<Exercise> get exercises => _exercises;
  List<Flow> get flows => _flows;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get searchQuery => _searchQuery;

  List<Exercise> get filteredExercises {
    if (_searchQuery.isEmpty) return _exercises;
    return _exercises
        .where((ex) =>
            ex.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            ex.description.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  List<Flow> get filteredFlows {
    if (_searchQuery.isEmpty) return _flows;
    return _flows
        .where((flow) =>
            flow.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            flow.description.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  /// Load exercises and flows
  Future<void> loadContent() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final exercisesResult = await _exerciseRepository.getAllExercises();
      final flowsResult = await _flowRepository.getAllFlows();

      _exercises = exercisesResult;
      _flows = flowsResult;
      _error = null;
    } catch (e) {
      _error = 'Failed to load content: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Set search query
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  /// Clear search query
  void clearSearch() {
    _searchQuery = '';
    notifyListeners();
  }

  /// Get exercises by category
  List<Exercise> getExercisesByCategory(ExerciseCategory category) {
    return _exercises.where((ex) => ex.category == category).toList();
  }

  /// Get exercises by difficulty
  List<Exercise> getExercisesByDifficulty(ExerciseDifficulty difficulty) {
    return _exercises.where((ex) => ex.difficulty == difficulty).toList();
  }

  /// Refresh content
  Future<void> refresh() async {
    _exerciseRepository.clearCache();
    _flowRepository.clearCache();
    await loadContent();
  }
}
