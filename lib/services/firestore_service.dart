import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/workout_plan.dart';
import '../models/workout_log.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  CollectionReference get _plans => _db.collection('workout_plans');
  CollectionReference get _logs => _db.collection('workout_logs');

  // stream plans for a user
  Stream<List<WorkoutPlan>> streamPlans(String ownerId) {
    return _plans
        .where('ownerId', isEqualTo: ownerId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) =>
            snap.docs.map((d) => WorkoutPlan.fromDoc(d)).toList());
  }

  Future<DocumentReference> addPlan(Map<String, dynamic> plan) async {
    // ensure createdAt is server timestamp
    final data = Map<String, dynamic>.from(plan);
    data['createdAt'] = FieldValue.serverTimestamp();
    return _plans.add(data);
  }

  Future<void> updatePlan(String id, Map<String, dynamic> data) {
    return _plans.doc(id).update(data);
  }

  Future<void> deletePlan(String id) {
    return _plans.doc(id).delete();
  }

  // logs
  Future<DocumentReference> addLog(WorkoutLog log) {
    return _logs.add(log.toMap());
  }

  Stream<List<WorkoutLog>> streamLogs(String userId) {
    return _logs.where('userId', isEqualTo: userId).orderBy('date', descending: true)
      .snapshots().map((snap) => snap.docs.map((d) => WorkoutLog.fromDoc(d)).toList());
  }
}
