
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/activity_provider.dart';
import '../providers/mood_provider.dart';
import '../providers/nutrition_provider.dart';
import '../providers/sleep_provider.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final moodProvider = Provider.of<MoodProvider>(context);
    final activityProvider = Provider.of<ActivityProvider>(context);
    final sleepProvider = Provider.of<SleepProvider>(context);
    final nutritionProvider = Provider.of<NutritionProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Insights'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Mood Insights',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            Text('Average Mood: ${moodProvider.moods.isEmpty ? 'N/A' : (moodProvider.moods.map((m) => m.rating).reduce((a, b) => a + b) / moodProvider.moods.length).toStringAsFixed(1)}'),
            const SizedBox(height: 20),
            Text(
              'Activity Insights',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            Text('Total Activities: ${activityProvider.activities.length}'),
            const SizedBox(height: 20),
            Text(
              'Sleep Insights',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            Text('Average Sleep: ${sleepProvider.sleeps.isEmpty ? 'N/A' : (sleepProvider.sleeps.map((s) => s.duration.inHours).reduce((a, b) => a + b) / sleepProvider.sleeps.length).toStringAsFixed(1)} hours'),
            const SizedBox(height: 20),
            Text(
              'Nutrition Insights',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            Text('Total Meals: ${nutritionProvider.meals.length}'),
            Text('Average Calories: ${nutritionProvider.meals.isEmpty ? 'N/A' : (nutritionProvider.meals.map((m) => m.calories).reduce((a, b) => a + b) / nutritionProvider.meals.length).toStringAsFixed(1)}'),
          ],
        ),
      ),
    );
  }
}
