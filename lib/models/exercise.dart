/// Difficulty level of an exercise
enum ExerciseDifficulty {
  beginner,
  intermediate,
  advanced,
  expert,
}

/// Category of vocal exercise
enum ExerciseCategory {
  warmup,
  breathing,
  scales,
  intervals,
  agility,
  range,
  resonance,
  articulation,
}

/// Represents a single vocal exercise
class Exercise {
  final String id;
  final String name;
  final String description;
  final String instructions; // Text instruction displayed before playing
  final String midiFilePath; // Relative path to MIDI file
  final int durationSeconds; // Estimated duration
  final ExerciseDifficulty difficulty;
  final ExerciseCategory category;
  final String? imageUrl; // Optional illustration
  final int defaultTempo; // Default BPM
  final int defaultKey; // Default key (0 = C, 1 = C#, etc.)

  const Exercise({
    required this.id,
    required this.name,
    required this.description,
    required this.instructions,
    required this.midiFilePath,
    required this.durationSeconds,
    required this.difficulty,
    required this.category,
    this.imageUrl,
    this.defaultTempo = 120,
    this.defaultKey = 0,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'instructions': instructions,
        'midiFilePath': midiFilePath,
        'durationSeconds': durationSeconds,
        'difficulty': difficulty.name,
        'category': category.name,
        'imageUrl': imageUrl,
        'defaultTempo': defaultTempo,
        'defaultKey': defaultKey,
      };

  factory Exercise.fromJson(Map<String, dynamic> json) {
    return Exercise(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      instructions: json['instructions'] as String,
      midiFilePath: json['midiFilePath'] as String,
      durationSeconds: json['durationSeconds'] as int,
      difficulty: ExerciseDifficulty.values.firstWhere(
        (e) => e.name == json['difficulty'],
        orElse: () => ExerciseDifficulty.beginner,
      ),
      category: ExerciseCategory.values.firstWhere(
        (e) => e.name == json['category'],
        orElse: () => ExerciseCategory.warmup,
      ),
      imageUrl: json['imageUrl'] as String?,
      defaultTempo: json['defaultTempo'] as int? ?? 120,
      defaultKey: json['defaultKey'] as int? ?? 0,
    );
  }

  Exercise copyWith({
    String? id,
    String? name,
    String? description,
    String? instructions,
    String? midiFilePath,
    int? durationSeconds,
    ExerciseDifficulty? difficulty,
    ExerciseCategory? category,
    String? imageUrl,
    int? defaultTempo,
    int? defaultKey,
  }) {
    return Exercise(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      instructions: instructions ?? this.instructions,
      midiFilePath: midiFilePath ?? this.midiFilePath,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      difficulty: difficulty ?? this.difficulty,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      defaultTempo: defaultTempo ?? this.defaultTempo,
      defaultKey: defaultKey ?? this.defaultKey,
    );
  }
}
