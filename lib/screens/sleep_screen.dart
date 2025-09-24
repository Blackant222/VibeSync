
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/sleep.dart';
import '../providers/sleep_provider.dart';

class SleepScreen extends StatefulWidget {
  const SleepScreen({super.key});

  @override
  State<SleepScreen> createState() => _SleepScreenState();
}

class _SleepScreenState extends State<SleepScreen> {
  TimeOfDay _startTime = TimeOfDay.now();
  TimeOfDay _endTime = TimeOfDay.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sleep Tracker'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    const Text('Start Time'),
                    ElevatedButton(
                      onPressed: () async {
                        final time = await showTimePicker(
                          context: context,
                          initialTime: _startTime,
                        );
                        if (time != null) {
                          setState(() {
                            _startTime = time;
                          });
                        }
                      },
                      child: Text(_startTime.format(context)),
                    ),
                  ],
                ),
                Column(
                  children: [
                    const Text('End Time'),
                    ElevatedButton(
                      onPressed: () async {
                        final time = await showTimePicker(
                          context: context,
                          initialTime: _endTime,
                        );
                        if (time != null) {
                          setState(() {
                            _endTime = time;
                          });
                        }
                      },
                      child: Text(_endTime.format(context)),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final now = DateTime.now();
                final start = DateTime(
                    now.year, now.month, now.day, _startTime.hour, _startTime.minute);
                final end = DateTime(
                    now.year, now.month, now.day, _endTime.hour, _endTime.minute);

                if (end.isAfter(start)) {
                  final sleep = Sleep(startTime: start, endTime: end);
                  Provider.of<SleepProvider>(context, listen: false).addSleep(sleep);
                }
              },
              child: const Text('Log Sleep'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Consumer<SleepProvider>(
                builder: (context, sleepProvider, child) {
                  return ListView.builder(
                    itemCount: sleepProvider.sleeps.length,
                    itemBuilder: (context, index) {
                      final sleep = sleepProvider.sleeps[index];
                      return ListTile(
                        leading: const Icon(Icons.bedtime),
                        title: Text(
                            '${sleep.startTime.format(context)} - ${sleep.endTime.format(context)}'),
                        subtitle: Text('${sleep.duration.inHours} hours, ${sleep.duration.inMinutes.remainder(60)} minutes'),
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
