import 'package:aggregate/importer.dart';

@immutable
class NgData {
  const NgData({
    required this.ngData,
    required this.ngCount,
    required this.ngProcessSelectedValue,
    required this.firstColumnOutProcess,
    required this.secondColumnOutProcess,
    required this.thirdColumnOutProcess,
    required this.fourthColumnOutProcess,
    required this.fifthColumnOutProcess,
    required this.firstTpColumn,
    required this.secondTpColumn,
    required this.thirdTpColumn,
    required this.fourthTpColumn,
    required this.fifthTpColumn,
    required this.firstColumnInProcess,
    required this.secondColumnInProcess,
    required this.thirdColumnInProcess,
    required this.fourthColumnInProcess,
    required this.fifthColumnInProcess,
  });
  final List<Map> ngData;
  final List<int> ngCount;
  final String ngProcessSelectedValue;
  // 工程外不良カウント
  final int firstColumnOutProcess;
  final int secondColumnOutProcess;
  final int thirdColumnOutProcess;
  final int fourthColumnOutProcess;
  final int fifthColumnOutProcess;
  // T・Pカウント
  final int firstTpColumn;
  final int secondTpColumn;
  final int thirdTpColumn;
  final int fourthTpColumn;
  final int fifthTpColumn;
  // 工程内不良カウント
  final int firstColumnInProcess;
  final int secondColumnInProcess;
  final int thirdColumnInProcess;
  final int fourthColumnInProcess;
  final int fifthColumnInProcess;

  NgData copyWith({
    List<Map>? ngData,
    List<int>? ngCount,
    String? ngProcessSelectedValue,
    int? firstColumnOutProcess,
    int? secondColumnOutProcess,
    int? thirdColumnOutProcess,
    int? fourthColumnOutProcess,
    int? fifthColumnOutProcess,
    int? firstTpColumn,
    int? secondTpColumn,
    int? thirdTpColumn,
    int? fourthTpColumn,
    int? fifthTpColumn,
    int? firstColumnInProcess,
    int? secondColumnInProcess,
    int? thirdColumnInProcess,
    int? fourthColumnInProcess,
    int? fifthColumnInProcess,
  }) {
    return NgData(
      ngData: ngData ?? this.ngData,
      ngCount: ngCount ?? this.ngCount,
      ngProcessSelectedValue:
          ngProcessSelectedValue ?? this.ngProcessSelectedValue,
      firstColumnOutProcess: firstColumnOutProcess ?? this.firstColumnOutProcess,
      secondColumnOutProcess: secondColumnOutProcess ?? this.secondColumnOutProcess,
      thirdColumnOutProcess: thirdColumnOutProcess ?? this.thirdColumnOutProcess,
      fourthColumnOutProcess: fourthColumnOutProcess ?? this.fourthColumnOutProcess,
      fifthColumnOutProcess: fifthColumnOutProcess ?? this.fifthColumnOutProcess,
      firstTpColumn: firstTpColumn ?? this.firstTpColumn,
      secondTpColumn: secondTpColumn ?? this.secondTpColumn,
      thirdTpColumn: thirdTpColumn ?? this.thirdTpColumn,
      fourthTpColumn: fourthTpColumn ?? this.fourthTpColumn,
      fifthTpColumn: fifthTpColumn ?? this.fifthTpColumn,
      firstColumnInProcess: firstColumnInProcess ?? this.firstColumnInProcess,
      secondColumnInProcess:
          secondColumnInProcess ?? this.secondColumnInProcess,
      thirdColumnInProcess: thirdColumnInProcess ?? this.thirdColumnInProcess,
      fourthColumnInProcess:
          fourthColumnInProcess ?? this.fourthColumnInProcess,
      fifthColumnInProcess: fifthColumnInProcess ?? this.fifthColumnInProcess,
    );
  }
}
