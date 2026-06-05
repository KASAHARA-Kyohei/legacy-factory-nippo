Duration calculateTotalDuration(DateTime startTime, DateTime endTime, List<TimeRange> excludedRanges) {
  if (endTime.isBefore(startTime)) {
    endTime = endTime.add(const Duration(days: 1));
  }
  Duration totalDuration = endTime.difference(startTime);

  for (final range in excludedRanges) {
    DateTime rangeStartTime = DateTime(startTime.year, startTime.month, startTime.day, range.startHour, range.startMinute);
    DateTime rangeEndTime = DateTime(startTime.year, startTime.month, startTime.day, range.endHour, range.endMinute);

    if (rangeEndTime.isBefore(rangeStartTime)) {
      rangeEndTime = rangeEndTime.add(const Duration(days: 1));
    }

    if (rangeStartTime.isAfter(rangeEndTime)) {
      rangeStartTime = rangeStartTime.subtract(const Duration(days: 1));
    }

    if (rangeStartTime.isBefore(endTime) && rangeEndTime.isAfter(startTime)) {
      Duration excludedDuration = rangeEndTime.difference(rangeStartTime);
      totalDuration -= excludedDuration;
      // print('この時間帯が除外されました: ${range.startHour.toString().padLeft(2, '0')}:${range.startMinute.toString().padLeft(2, '0')} - ${range.endHour.toString().padLeft(2, '0')}:${range.endMinute.toString().padLeft(2, '0')}');
    }
  }
  return totalDuration;
}


class TimeRange {
  final int startHour;
  final int startMinute;
  final int endHour;
  final int endMinute;

  TimeRange({
    required this.startHour,
    required this.startMinute,
    required this.endHour,
    required this.endMinute,
  });
}
