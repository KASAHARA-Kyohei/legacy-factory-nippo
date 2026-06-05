// ignore_for_file: must_be_immutable

import 'package:aggregate/importer.dart';

@immutable
class EquipmentStoppageData {EquipmentStoppageData({required this.start, required this.end});
  DateTime start;
  DateTime end;
  EquipmentStoppageData copyWith({
    DateTime? start,
    DateTime? end,
  }) {
    return EquipmentStoppageData(
        start: start ?? this.start, end: end ?? this.end);
  }
}

