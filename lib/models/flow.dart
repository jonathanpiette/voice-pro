import 'exercise.dart';

/// Represents a predefined sequence of exercises
class Flow {
  final String id;
  final String name;
  final String description;
  final List<String> exerciseIds; // Ordered list of exercise IDs
  final int estimatedDurationMinutes;
  final ExerciseDifficulty difficulty;
  final String? imageUrl;

  const Flow({
    required this.id,
    required this.name,
    required this.description,
    required this.exerciseIds,
    required this.estimatedDurationMinutes,
    required this.difficulty,
    this.imageUrl,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'exerciseIds': exerciseIds,
        'estimatedDurationMinutes': estimatedDurationMinutes,
        'difficulty': difficulty.name,
        'imageUrl': imageUrl,
      };

  factory Flow.fromJson(Map<String, dynamic> json) {
    return Flow(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      exerciseIds: (json['exerciseIds'] as List).cast<String>(),
      estimatedDurationMinutes: json['estimatedDurationMinutes'] as int,
      difficulty: ExerciseDifficulty.values.firstWhere(
        (e) => e.name == json['difficulty'],
        orElse: () => ExerciseDifficulty.beginner,
      ),
      imageUrl: json['imageUrl'] as String?,
    );
  }

  Flow copyWith({
    String? id,
    String? name,
    String? description,
    List<String>? exerciseIds,
    int? estimatedDurationMinutes,
    ExerciseDifficulty? difficulty,
    String? imageUrl,
  }) {
    return Flow(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      exerciseIds: exerciseIds ?? this.exerciseIds,
      estimatedDurationMinutes:
          estimatedDurationMinutes ?? this.estimatedDurationMinutes,
      difficulty: difficulty ?? this.difficulty,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}
