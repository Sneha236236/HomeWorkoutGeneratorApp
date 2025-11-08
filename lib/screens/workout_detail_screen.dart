import 'package:flutter/material.dart';
import '../models/workout_plan.dart';
import 'timer_screen.dart';

class WorkoutDetailScreen extends StatelessWidget {
  final WorkoutPlan plan;
  const WorkoutDetailScreen({super.key, required this.plan});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(plan.name),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Goal: ${plan.goal}', style: const TextStyle(fontSize: 16)),
            if (plan.equipment.isNotEmpty)
              Text('Equipment: ${plan.equipment}', style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            const Text(
              'Exercises:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: plan.exercises.isNotEmpty
                  ? ListView.builder(
                      itemCount: plan.exercises.length,
                      itemBuilder: (ctx, i) {
                        final ex = plan.exercises[i] as Map<String, dynamic>;
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            title: Text(ex['name'] ?? 'Exercise'),
                            subtitle: Text(
                              'Sets: ${ex['sets'] ?? '-'}   Reps: ${ex['reps'] ?? '-'}',
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.play_arrow, color: Colors.deepPurple),
                              onPressed: () {
                                final seconds = (ex['reps'] != null ? ex['reps'] as int : 20) * 2;

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => TimerScreen(
                                      exerciseName: ex['name'] ?? '',
                                      seconds: seconds, workoutDuration: 0,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      },
                    )
                  : const Center(child: Text("No exercises found.")),
            ),
          ],
        ),
      ),
    );
  }
}
