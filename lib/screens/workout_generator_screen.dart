import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/firestore_service.dart';

class WorkoutGeneratorScreen extends StatefulWidget {
  const WorkoutGeneratorScreen({super.key});
  @override State<WorkoutGeneratorScreen> createState() => _WorkoutGeneratorScreenState();
}

class _WorkoutGeneratorScreenState extends State<WorkoutGeneratorScreen> {
  final _equipmentCtrl = TextEditingController();
  String _goal = 'General';
  int _duration = 20;
  bool _loading = false;
  final FirestoreService _service = FirestoreService();

  List<Map<String,dynamic>> _generateExercises(String goal) {
    final g = goal.toLowerCase();
    if (g.contains('strength')) {
      return [
        {'name': 'Push Ups', 'sets': 3, 'reps': 12, 'videoUrl': ''},
        {'name': 'Squats', 'sets': 3, 'reps': 15, 'videoUrl': ''},
        {'name': 'Plank', 'sets': 3, 'reps': 60, 'videoUrl': ''},
      ];
    } else if (g.contains('cardio')) {
      return [
        {'name': 'Jumping Jacks', 'sets': 3, 'reps': 40, 'videoUrl': ''},
        {'name': 'Burpees', 'sets': 3, 'reps': 12, 'videoUrl': ''},
      ];
    } else {
      return [
        {'name': 'Bodyweight Squats', 'sets': 3, 'reps': 15, 'videoUrl': ''},
        {'name': 'Plank', 'sets': 3, 'reps': 60, 'videoUrl': ''},
      ];
    }
  }

  Future<void> _generateAndSave() async {
    setState(() => _loading = true);
    final uid = FirebaseAuth.instance.currentUser?.uid ?? 'anon';
    final exercises = _generateExercises(_goal);
    final plan = {
      'ownerId': uid,
      'name': '$_goal ${_duration}min',
      'goal': _goal,
      'equipment': _equipmentCtrl.text.trim(),
      'duration': _duration,
      'exercises': exercises,
    };
    await _service.addPlan(plan);
    setState(() => _loading = false);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Plan saved')));
    }
  }

  @override void dispose() {
    _equipmentCtrl.dispose();
    super.dispose();
  }

  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Generate Workout')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(children: [
          TextField(controller: _equipmentCtrl, decoration: const InputDecoration(labelText: 'Equipment (e.g. dumbbells, none)')),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            // value on FormField is deprecated in favor of initialValue.
            value: _goal,
            items: ['General', 'Strength', 'Cardio', 'Flexibility'].map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(),
            onChanged: (v) => setState(() => _goal = v ?? 'General'),
            decoration: const InputDecoration(labelText: 'Goal'),
          ),
          const SizedBox(height: 12),
          Row(children: [
            const Text('Duration (min):'),
            Expanded(
              child: Slider(value: _duration.toDouble(), min: 10, max: 60, divisions: 5, label: '$_duration', onChanged: (v) => setState(() => _duration = v.toInt())),
            ),
            Text('$_duration'),
          ]),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: _loading ? null : _generateAndSave, child: _loading ? const CircularProgressIndicator(color: Colors.white) : const Text('Generate & Save')),
        ]),
      ),
    );
  }
}