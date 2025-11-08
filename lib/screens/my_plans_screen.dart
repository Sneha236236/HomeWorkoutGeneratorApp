import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:share_plus/share_plus.dart';
import '../services/firestore_service.dart';
import '../models/workout_plan.dart';
import 'workout_detail_screen.dart';

class MyPlansScreen extends StatelessWidget {
  const MyPlansScreen({super.key});
  @override Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid ?? 'anon';
    final svc = FirestoreService();
    return Scaffold(
      appBar: AppBar(title: const Text('My Plans')),
      body: StreamBuilder<List<WorkoutPlan>>(
        stream: svc.streamPlans(uid),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          final plans = snap.data ?? [];
          if (plans.isEmpty) return const Center(child: Text('No saved plans'));
          return ListView.builder(
            itemCount: plans.length,
            itemBuilder: (ctx, i) {
              final p = plans[i];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: ListTile(
                  title: Text(p.name),
                  subtitle: Text('${p.goal} • ${p.duration} min'),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => WorkoutDetailScreen(plan: p))),
                  trailing: PopupMenuButton<String>(
                    onSelected: (v) async {
                      if (v == 'share') {
                        Share.share('Try my workout: ${p.name}\nGoal: ${p.goal}\nDuration: ${p.duration} min');
                      } else if (v == 'delete') {
                        await svc.deletePlan(p.id);
                      }
                    },
                    itemBuilder: (_) => const [
                      PopupMenuItem(value: 'share', child: Text('Share')),
                      PopupMenuItem(value: 'delete', child: Text('Delete')),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
