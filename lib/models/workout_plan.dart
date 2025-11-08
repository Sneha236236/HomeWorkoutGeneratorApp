import 'package:cloud_firestore/cloud_firestore.dart';

class WorkoutPlan {
  final String id;
  final String ownerId;
  final String name;
  final String goal;
  final String equipment;
  final int duration;
  final List<dynamic> exercises;
  final Timestamp? createdAt;

  WorkoutPlan({
    required this.id,
    required this.ownerId,
    required this.name,
    required this.goal,
    required this.equipment,
    required this.duration,
    required this.exercises,
    this.createdAt,
  });

  factory WorkoutPlan.fromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    return WorkoutPlan(
      id: doc.id,
      ownerId: d['ownerId'] ?? '',
      name: d['name'] ?? '',
      goal: d['goal'] ?? '',
      equipment: d['equipment'] ?? '',
      duration: (d['duration'] ?? 0) is int ? d['duration'] as int : int.tryParse('${d['duration']}') ?? 0,
      exercises: d['exercises'] ?? [],
      createdAt: d['createdAt'] as Timestamp?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'ownerId': ownerId,
      'name': name,
      'goal': goal,
      'equipment': equipment,
      'duration': duration,
      'exercises': exercises,
      'createdAt': createdAt ?? FieldValue.serverTimestamp(),
    };
  }
}
