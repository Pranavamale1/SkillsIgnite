
import 'package:uuid/uuid.dart';

class Workout {
  final String id;
  final String name;
  final String duration;
  final String targetMuscles;
  final int calories;
  final String? description;
  bool isStarted;
  int completedSets;

  Workout({
    String? id,
    required this.name,
    required this.duration,
    required this.targetMuscles,
    required this.calories,
    this.description,
    this.isStarted = false,
    this.completedSets = 0,
  }) : id = id ?? const Uuid().v4();

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'duration': duration,
        'targetMuscles': targetMuscles,
        'calories': calories,
        'description': description,
        'isStarted': isStarted,
        'completedSets': completedSets,
      };

  factory Workout.fromJson(Map<String, dynamic> json) => Workout(
        id: json['id'],
        name: json['name'] ?? 'Exercise',
        duration: json['duration'] ?? '3 sets × 10 reps',
        targetMuscles: json['targetMuscles'] ?? 'Full Body',
        calories: json['calories'] ?? 50,
        description: json['description'],
        isStarted: json['isStarted'] ?? false,
        completedSets: json['completedSets'] ?? 0,
      );

  Workout copyWith({
    String? id,
    String? name,
    String? duration,
    String? targetMuscles,
    int? calories,
    String? description,
    bool? isStarted,
    int? completedSets,
  }) {
    return Workout(
      id: id ?? this.id,
      name: name ?? this.name,
      duration: duration ?? this.duration,
      targetMuscles: targetMuscles ?? this.targetMuscles,
      calories: calories ?? this.calories,
      description: description ?? this.description,
      isStarted: isStarted ?? this.isStarted,
      completedSets: completedSets ?? this.completedSets,
    );
  }

  // Extract set count from duration string (e.g., "4 sets × 12 reps" -> 4)
  int get totalSets {
    final match = RegExp(r'(\d+)\s*sets').firstMatch(duration);
    return match != null ? int.parse(match.group(1)!) : 3;
  }
}

class Message {
  final String id;
  final String text;
  final MessageSender sender;
  final DateTime timestamp;

  Message({
    String? id,
    required this.text,
    required this.sender,
    DateTime? timestamp,
  })  : id = id ?? const Uuid().v4(),
        timestamp = timestamp ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'id': id,
        'text': text,
        'sender': sender.toString(),
        'timestamp': timestamp.toIso8601String(),
      };

  factory Message.fromJson(Map<String, dynamic> json) => Message(
        id: json['id'],
        text: json['text'],
        sender: json['sender'] == 'MessageSender.user'
            ? MessageSender.user
            : MessageSender.ai,
        timestamp: DateTime.parse(json['timestamp']),
      );
}

enum MessageSender { user, ai }

