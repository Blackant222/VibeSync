
import 'package:flutter/material.dart';
import '../models/sleep.dart';

class SleepProvider with ChangeNotifier {
  final List<Sleep> _sleeps = [];

  List<Sleep> get sleeps => _sleeps;

  void addSleep(Sleep sleep) {
    _sleeps.add(sleep);
    notifyListeners();
  }
}
