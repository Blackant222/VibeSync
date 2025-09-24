
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/mood.dart';
import '../providers/mood_provider.dart';

class MoodTrackerScreen extends StatefulWidget {
  const MoodTrackerScreen({super.key});

  @override
  State<MoodTrackerScreen> createState() => _MoodTrackerScreenState();
}

class _MoodTrackerScreenState extends State<MoodTrackerScreen> {
  double _currentMoodRating = 5;
  final TextEditingController _tagsController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mood Tracker'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'How are you feeling?',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            Slider(
              value: _currentMoodRating,
              min: 1,
              max: 10,
              divisions: 9,
              label: _currentMoodRating.round().toString(),
              onChanged: (double value) {
                setState(() {
                  _currentMoodRating = value;
                });
              },
            ),
            TextField(
              controller: _tagsController,
              decoration: const InputDecoration(
                labelText: 'Tags (comma-separated)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final tags = _tagsController.text
                    .split(',')
                    .map((tag) => tag.trim())
                    .where((tag) => tag.isNotEmpty)
                    .toList();

                final mood = Mood(
                  rating: _currentMoodRating.toInt(),
                  tags: tags,
                  timestamp: DateTime.now(),
                );

                Provider.of<MoodProvider>(context, listen: false).addMood(mood);
                _tagsController.clear();
                setState(() {
                  _currentMoodRating = 5;
                });
              },
              child: const Text('Log Mood'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Consumer<MoodProvider>(
                builder: (context, moodProvider, child) {
                  return ListView.builder(
                    itemCount: moodProvider.moods.length,
                    itemBuilder: (context, index) {
                      final mood = moodProvider.moods[index];
                      return ListTile(
                        leading: CircleAvatar(
                          child: Text(mood.rating.toString()),
                        ),
                        title: Text(mood.timestamp.toString()),
                        subtitle: Text(mood.tags.join(', ')),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
