/// Type of training session
enum SessionType {
  exercise,
  flow,
}

/// Represents a completed training session
class Session {
  final String id;
  final DateTime startTime;
  final DateTime endTime;
  final SessionType type;
  final String contentId; // Exercise ID or Flow ID
  final String contentName; // Exercise or Flow name
  final int tempo;
  final int transposeOffset;
  final double volume;

  Session({
    required this.id,
    required this.startTime,
    required this.endTime,
    required this.type,
    required this.contentId,
    required this.contentName,
    required this.tempo,
    required this.transposeOffset,
    required this.volume,
  });

  int get durationSeconds => endTime.difference(startTime).inSeconds;

  Map<String, dynamic> toJson() => {
        'id': id,
        'startTime': startTime.toIso8601String(),
        'endTime': endTime.toIso8601String(),
        'type': type.name,
        'contentId': contentId,
        'contentName': contentName,
        'tempo': tempo,
        'transposeOffset': transposeOffset,
        'volume': volume,
      };

  factory Session.fromJson(Map<String, dynamic> json) {
    return Session(
      id: json['id'] as String,
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: DateTime.parse(json['endTime'] as String),
      type: SessionType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => SessionType.exercise,
      ),
      contentId: json['contentId'] as String,
      contentName: json['contentName'] as String,
      tempo: json['tempo'] as int,
      transposeOffset: json['transposeOffset'] as int,
      volume: (json['volume'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'startTime': startTime.millisecondsSinceEpoch,
        'endTime': endTime.millisecondsSinceEpoch,
        'type': type.name,
        'contentId': contentId,
        'contentName': contentName,
        'tempo': tempo,
        'transposeOffset': transposeOffset,
        'volume': volume,
      };

  factory Session.fromMap(Map<String, dynamic> map) {
    return Session(
      id: map['id'] as String,
      startTime: DateTime.fromMillisecondsSinceEpoch(map['startTime'] as int),
      endTime: DateTime.fromMillisecondsSinceEpoch(map['endTime'] as int),
      type: SessionType.values.firstWhere(
        (e) => e.name == map['type'],
        orElse: () => SessionType.exercise,
      ),
      contentId: map['contentId'] as String,
      contentName: map['contentName'] as String,
      tempo: map['tempo'] as int,
      transposeOffset: map['transposeOffset'] as int,
      volume: (map['volume'] as num).toDouble(),
    );
  }
}
