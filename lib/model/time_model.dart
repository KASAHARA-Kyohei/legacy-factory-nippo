import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 以下はriverpodのモデル
final timeProvider = ChangeNotifierProvider((ref) => TimeModel());

class TimeModel extends ChangeNotifier {
  DateTime timeCountStart = DateTime.now();
  DateTime timeCountEnd = DateTime.now();

  void startCount() {
    timeCountStart = DateTime.now();
    notifyListeners();
  }

  void endCount() {
    timeCountEnd = DateTime.now();
    notifyListeners();
  }
}
