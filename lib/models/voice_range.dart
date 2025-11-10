/// Represents different vocal ranges/tessitura types
enum VoiceRangeType {
  soprano,
  mezzoSoprano,
  alto,
  countertenor,
  tenor,
  baritone,
  bass,
  custom,
}

/// Voice range configuration with transpose values
class VoiceRange {
  final VoiceRangeType type;
  final String name;
  final int transposeOffset; // Semitones offset from base pitch

  const VoiceRange({
    required this.type,
    required this.name,
    required this.transposeOffset,
  });

  static const List<VoiceRange> predefinedRanges = [
    VoiceRange(
      type: VoiceRangeType.soprano,
      name: 'Soprano',
      transposeOffset: 12,
    ),
    VoiceRange(
      type: VoiceRangeType.mezzoSoprano,
      name: 'Mezzo-Soprano',
      transposeOffset: 7,
    ),
    VoiceRange(
      type: VoiceRangeType.alto,
      name: 'Alto',
      transposeOffset: 5,
    ),
    VoiceRange(
      type: VoiceRangeType.countertenor,
      name: 'Countertenor',
      transposeOffset: 0,
    ),
    VoiceRange(
      type: VoiceRangeType.tenor,
      name: 'Tenor',
      transposeOffset: 0,
    ),
    VoiceRange(
      type: VoiceRangeType.baritone,
      name: 'Baritone',
      transposeOffset: -5,
    ),
    VoiceRange(
      type: VoiceRangeType.bass,
      name: 'Bass',
      transposeOffset: -12,
    ),
  ];

  static VoiceRange getDefault() => predefinedRanges[4]; // Tenor

  Map<String, dynamic> toJson() => {
        'type': type.name,
        'name': name,
        'transposeOffset': transposeOffset,
      };

  factory VoiceRange.fromJson(Map<String, dynamic> json) {
    return VoiceRange(
      type: VoiceRangeType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => VoiceRangeType.tenor,
      ),
      name: json['name'] as String,
      transposeOffset: json['transposeOffset'] as int,
    );
  }
}
