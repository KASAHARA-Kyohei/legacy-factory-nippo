import 'package:aggregate/importer.dart';

@immutable
class ReportData {
  const ReportData({
    required this.partData,
    required this.sectionList,
    required this.dateList,
    required this.selectedDate,
    required this.shiftSelectedValue,
    required this.amOrPmSelectedValue,
    required this.itemSelectedValue,
    required this.startSelectedTime,
    required this.endSelectedTime,
    required this.factoryStartTime,
    required this.factoryEndTime,
    required this.factoryTodayTime,
    required this.human,
    required this.humanHelper,
    required this.humanController,
    required this.humanHelperController,
  });
  final List<String> partData;
// ショップ名格納リスト
  final List<String> sectionList;

  final List<String> dateList;
// カレンダー初期表示変数
  final DateTime selectedDate;
// 空にするとnullエラー、ドロップダウン初期値
  final String shiftSelectedValue;
  final String amOrPmSelectedValue;
  final String itemSelectedValue;

  final DateTime startSelectedTime;
  final DateTime endSelectedTime;
  final DateTime factoryStartTime;
  final DateTime factoryEndTime;
  final int factoryTodayTime;
  final String human;
  final String humanHelper;
  final TextEditingController humanController;
  final TextEditingController humanHelperController;

  ReportData copyWith({
    List<String>? partData,
    List<String>? sectionList,
    List<String>? dateList,
    DateTime? selectedDate,
    String? shiftSelectedValue,
    String? amOrPmSelectedValue,
    String? itemSelectedValue,
    DateTime? startSelectedTime,
    DateTime? endSelectedTime,
    DateTime? factoryStartTime,
    DateTime? factoryEndTime,
    int? factoryTodayTime,
    String? human,
    String? humanHelper,
    TextEditingController? humanController,
    TextEditingController? humanHelperController,
  }) {
    return ReportData(
      partData: partData ?? this.partData,
      sectionList: sectionList ?? this.sectionList,
      dateList: dateList ?? this.dateList,
      selectedDate: selectedDate ?? this.selectedDate,
      shiftSelectedValue: shiftSelectedValue ?? this.shiftSelectedValue,
      amOrPmSelectedValue: amOrPmSelectedValue ?? this.amOrPmSelectedValue,
      itemSelectedValue: itemSelectedValue ?? this.itemSelectedValue,
      startSelectedTime: startSelectedTime ?? this.startSelectedTime,
      endSelectedTime: endSelectedTime ?? this.endSelectedTime,
      factoryStartTime: factoryStartTime ?? this.factoryStartTime,
      factoryEndTime: factoryEndTime ?? this.factoryEndTime,
      factoryTodayTime: factoryTodayTime ?? this.factoryTodayTime,
      human: human ?? this.human,
      humanHelper: humanHelper ?? this.humanHelper,
      humanController: humanController ?? this.humanController,
      humanHelperController: humanHelperController ?? this.humanHelperController,
    );
  }
}
