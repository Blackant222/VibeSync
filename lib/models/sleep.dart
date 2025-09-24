
class Sleep {
  final DateTime startTime;
  final DateTime endTime;

  Sleep({required this.startTime, required this.endTime});

  Duration get duration => endTime.difference(startTime);
}
