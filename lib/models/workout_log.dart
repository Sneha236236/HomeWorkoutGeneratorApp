import 'package:cloud_firestore/cloud_firestore.dart';

class WorkoutLog {
  final String id;
  final String userId;
  final String planId;
  final DateTime date;
  final int duration;
  final int calories;

  WorkoutLog({
    required this.id,
    required this.userId,
    required this.planId,
    required this.date,
    required this.duration,
    this.calories = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'planId': planId,
      'date': Timestamp.fromDate(date),
      'duration': duration,
      'calories': calories,
    };
  }

  factory WorkoutLog.fromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    return WorkoutLog(
      id: doc.id,
      userId: d['userId'] ?? '',
      planId: d['planId'] ?? '',
      date: (d['date'] as Timestamp).toDate(),
      duration: (d['duration'] ?? 0) is int ? d['duration'] as int : int.tryParse('${d['duration']}') ?? 0,
      calories: (d['calories'] ?? 0) is int ? d['calories'] as int : int.tryParse('${d['calories']}') ?? 0,
    );
  }
}
