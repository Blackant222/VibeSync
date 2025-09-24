
import 'package:flutter/material.dart';
import '../models/activity.dart';

class ActivityProvider with ChangeNotifier {
  final List<Activity> _activities = [];

  List<Activity> get activities => _activities;

  void addActivity(Activity activity) {
    _activities.add(activity);
    notifyListeners();
  }
}
