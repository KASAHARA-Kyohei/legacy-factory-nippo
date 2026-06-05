import 'package:aggregate/importer.dart';

@immutable
class HandleData {
  const HandleData({
    required this.handleData,
    required this.notOperatedStoppageFirstColumnData,
    required this.notOperatedStoppageSecondColumnData,
    required this.notOperatedStoppageThirdColumnData,
    required this.notOperatedStoppageFourthColumnData,
    required this.notOperatedStoppageFifthColumnData,
    required this.plannedOutageFirstColumnData,
    required this.plannedOutageSecondColumnData,
    required this.plannedOutageThirdColumnData,
    required this.plannedOutageFourthColumnData,
    required this.plannedOutageFifthColumnData,
    required this.frequentStoppageFirstColumnData,
    required this.frequentStoppageSecondColumnData,
    required this.frequentStoppageThirdColumnData,
    required this.frequentStoppageFourthColumnData,
    required this.frequentStoppageFifthColumnData,
    required this.toolChangeStoppageFirstColumnData,
    required this.toolChangeStoppageSecondColumnData,
    required this.toolChangeStoppageThirdColumnData,
    required this.toolChangeStoppageFourthColumnData,
    required this.toolChangeStoppageFifthColumnData,
    required this.qualityResponseTimeFirstColumnData,
    required this.qualityResponseTimeSecondColumnData,
    required this.qualityResponseTimeThirdColumnData,
    required this.qualityResponseTimeFourthColumnData,
    required this.qualityResponseTimeFifthColumnData,
    required this.pmTimeFirstColumnData,
    required this.pmTimeSecondColumnData,
    required this.pmTimeThirdColumnData,
    required this.pmTimeFourthColumnData,
    required this.pmTimeFifthColumnData,
    required this.maintenanceRepairStoppageFirstColumnData,
    required this.maintenanceRepairStoppageSecondColumnData,
    required this.maintenanceRepairStoppageThirdColumnData,
    required this.maintenanceRepairStoppageFourthColumnData,
    required this.maintenanceRepairStoppageFifthColumnData,
    required this.waitStoppageFirstColumnData,
    required this.waitStoppageSecondColumnData,
    required this.waitStoppageThirdColumnData,
    required this.waitStoppageFourthColumnData,
    required this.waitStoppageFifthColumnData,
    required this.notCheckEnd,
  });
  final List<Map> handleData;
  // 非稼働時間定義
  final List<int> notOperatedStoppageFirstColumnData;
  final List<int> notOperatedStoppageSecondColumnData;
  final List<int> notOperatedStoppageThirdColumnData;
  final List<int> notOperatedStoppageFourthColumnData;
  final List<int> notOperatedStoppageFifthColumnData;
  // 計画停止時間定義
  final List<int> plannedOutageFirstColumnData;
  final List<int> plannedOutageSecondColumnData;
  final List<int> plannedOutageThirdColumnData;
  final List<int> plannedOutageFourthColumnData;
  final List<int> plannedOutageFifthColumnData;
  // 頻発停止時間定義
  final List<int> frequentStoppageFirstColumnData;
  final List<int> frequentStoppageSecondColumnData;
  final List<int> frequentStoppageThirdColumnData;
  final List<int> frequentStoppageFourthColumnData;
  final List<int> frequentStoppageFifthColumnData;
  // 刃具交換時間定義
  final List<int> toolChangeStoppageFirstColumnData;
  final List<int> toolChangeStoppageSecondColumnData;
  final List<int> toolChangeStoppageThirdColumnData;
  final List<int> toolChangeStoppageFourthColumnData;
  final List<int> toolChangeStoppageFifthColumnData;
  // 品質対応時間定義
  final List<int> qualityResponseTimeFirstColumnData;
  final List<int> qualityResponseTimeSecondColumnData;
  final List<int> qualityResponseTimeThirdColumnData;
  final List<int> qualityResponseTimeFourthColumnData;
  final List<int> qualityResponseTimeFifthColumnData;
  // 自主点検時間定義
  final List<int> pmTimeFirstColumnData;
  final List<int> pmTimeSecondColumnData;
  final List<int> pmTimeThirdColumnData;
  final List<int> pmTimeFourthColumnData;
  final List<int> pmTimeFifthColumnData;
  // 保全修理時間定義
  final List<int> maintenanceRepairStoppageFirstColumnData;
  final List<int> maintenanceRepairStoppageSecondColumnData;
  final List<int> maintenanceRepairStoppageThirdColumnData;
  final List<int> maintenanceRepairStoppageFourthColumnData;
  final List<int> maintenanceRepairStoppageFifthColumnData;
  // 待ち時間定義
  final List<int> waitStoppageFirstColumnData;
  final List<int> waitStoppageSecondColumnData;
  final List<int> waitStoppageThirdColumnData;
  final List<int> waitStoppageFourthColumnData;
  final List<int> waitStoppageFifthColumnData;
  // チェックボックス
  final bool notCheckEnd;

  HandleData copyWith({
    List<Map>? handleData,
    List<int>? notOperatedStoppageFirstColumnData,
    List<int>? notOperatedStoppageSecondColumnData,
    List<int>? notOperatedStoppageThirdColumnData,
    List<int>? notOperatedStoppageFourthColumnData,
    List<int>? notOperatedStoppageFifthColumnData,
    List<int>? plannedOutageFirstColumnData,
    List<int>? plannedOutageSecondColumnData,
    List<int>? plannedOutageThirdColumnData,
    List<int>? plannedOutageFourthColumnData,
    List<int>? plannedOutageFifthColumnData,
    List<int>? frequentStoppageFirstColumnData,
    List<int>? frequentStoppageSecondColumnData,
    List<int>? frequentStoppageThirdColumnData,
    List<int>? frequentStoppageFourthColumnData,
    List<int>? frequentStoppageFifthColumnData,
    List<int>? toolChangeStoppageFirstColumnData,
    List<int>? toolChangeStoppageSecondColumnData,
    List<int>? toolChangeStoppageThirdColumnData,
    List<int>? toolChangeStoppageFourthColumnData,
    List<int>? toolChangeStoppageFifthColumnData,
    List<int>? qualityResponseTimeFirstColumnData,
    List<int>? qualityResponseTimeSecondColumnData,
    List<int>? qualityResponseTimeThirdColumnData,
    List<int>? qualityResponseTimeFourthColumnData,
    List<int>? qualityResponseTimeFifthColumnData,
    List<int>? pmTimeFirstColumnData,
    List<int>? pmTimeSecondColumnData,
    List<int>? pmTimeThirdColumnData,
    List<int>? pmTimeFourthColumnData,
    List<int>? pmTimeFifthColumnData,
    List<int>? maintenanceRepairStoppageFirstColumnData,
    List<int>? maintenanceRepairStoppageSecondColumnData,
    List<int>? maintenanceRepairStoppageThirdColumnData,
    List<int>? maintenanceRepairStoppageFourthColumnData,
    List<int>? maintenanceRepairStoppageFifthColumnData,
    List<int>? waitStoppageFirstColumnData,
    List<int>? waitStoppageSecondColumnData,
    List<int>? waitStoppageThirdColumnData,
    List<int>? waitStoppageFourthColumnData,
    List<int>? waitStoppageFifthColumnData,
    bool? notCheckEnd,
  }) {
    return HandleData(
      handleData: handleData ?? this.handleData,
      notOperatedStoppageFirstColumnData: notOperatedStoppageFirstColumnData ??
          this.notOperatedStoppageFirstColumnData,
      notOperatedStoppageSecondColumnData:
          notOperatedStoppageSecondColumnData ??
              this.notOperatedStoppageSecondColumnData,
      notOperatedStoppageThirdColumnData: notOperatedStoppageThirdColumnData ??
          this.notOperatedStoppageThirdColumnData,
      notOperatedStoppageFourthColumnData:
          notOperatedStoppageFourthColumnData ??
              this.notOperatedStoppageFourthColumnData,
      notOperatedStoppageFifthColumnData: notOperatedStoppageFifthColumnData ??
          this.notOperatedStoppageFifthColumnData,
      plannedOutageFirstColumnData:
          plannedOutageFirstColumnData ?? this.plannedOutageFirstColumnData,
      plannedOutageSecondColumnData:
          plannedOutageSecondColumnData ?? this.plannedOutageSecondColumnData,
      plannedOutageThirdColumnData:
          plannedOutageThirdColumnData ?? this.plannedOutageThirdColumnData,
      plannedOutageFourthColumnData:
          plannedOutageFourthColumnData ?? this.plannedOutageFourthColumnData,
      plannedOutageFifthColumnData:
          plannedOutageFifthColumnData ?? this.plannedOutageFifthColumnData,
      frequentStoppageFirstColumnData: frequentStoppageFirstColumnData ??
          this.frequentStoppageFirstColumnData,
      frequentStoppageSecondColumnData: frequentStoppageSecondColumnData ??
          this.frequentStoppageSecondColumnData,
      frequentStoppageThirdColumnData: frequentStoppageThirdColumnData ??
          this.frequentStoppageThirdColumnData,
      frequentStoppageFourthColumnData: frequentStoppageFourthColumnData ??
          this.frequentStoppageFourthColumnData,
      frequentStoppageFifthColumnData: frequentStoppageFifthColumnData ??
          this.frequentStoppageFifthColumnData,
      toolChangeStoppageFirstColumnData: toolChangeStoppageFirstColumnData ??
          this.toolChangeStoppageFirstColumnData,
      toolChangeStoppageSecondColumnData: toolChangeStoppageSecondColumnData ??
          this.toolChangeStoppageSecondColumnData,
      toolChangeStoppageThirdColumnData: toolChangeStoppageThirdColumnData ??
          this.toolChangeStoppageThirdColumnData,
      toolChangeStoppageFourthColumnData: toolChangeStoppageFourthColumnData ??
          this.toolChangeStoppageFourthColumnData,
      toolChangeStoppageFifthColumnData: toolChangeStoppageFifthColumnData ??
          this.toolChangeStoppageFifthColumnData,
      qualityResponseTimeFirstColumnData: qualityResponseTimeFirstColumnData ??
          this.qualityResponseTimeFirstColumnData,
      qualityResponseTimeSecondColumnData:
          qualityResponseTimeSecondColumnData ??
              this.qualityResponseTimeSecondColumnData,
      qualityResponseTimeThirdColumnData: qualityResponseTimeThirdColumnData ??
          this.qualityResponseTimeThirdColumnData,
      qualityResponseTimeFourthColumnData:
          qualityResponseTimeFourthColumnData ??
              this.qualityResponseTimeFourthColumnData,
      qualityResponseTimeFifthColumnData: qualityResponseTimeFifthColumnData ??
          this.qualityResponseTimeFifthColumnData,
      pmTimeFirstColumnData:
          pmTimeFirstColumnData ?? this.pmTimeFirstColumnData,
      pmTimeSecondColumnData:
          pmTimeSecondColumnData ?? this.pmTimeSecondColumnData,
      pmTimeThirdColumnData:
          pmTimeThirdColumnData ?? this.pmTimeThirdColumnData,
      pmTimeFourthColumnData:
          pmTimeFourthColumnData ?? this.pmTimeFourthColumnData,
      pmTimeFifthColumnData:
          pmTimeFifthColumnData ?? this.pmTimeFifthColumnData,
      maintenanceRepairStoppageFirstColumnData:
          maintenanceRepairStoppageFirstColumnData ??
              this.maintenanceRepairStoppageFirstColumnData,
      maintenanceRepairStoppageSecondColumnData:
          maintenanceRepairStoppageSecondColumnData ??
              this.maintenanceRepairStoppageSecondColumnData,
      maintenanceRepairStoppageThirdColumnData:
          maintenanceRepairStoppageThirdColumnData ??
              this.maintenanceRepairStoppageThirdColumnData,
      maintenanceRepairStoppageFourthColumnData:
          maintenanceRepairStoppageFourthColumnData ??
              this.maintenanceRepairStoppageFourthColumnData,
      maintenanceRepairStoppageFifthColumnData:
          maintenanceRepairStoppageFifthColumnData ??
              this.maintenanceRepairStoppageFifthColumnData,
      waitStoppageFirstColumnData:
          waitStoppageFirstColumnData ?? this.waitStoppageFirstColumnData,
      waitStoppageSecondColumnData:
          waitStoppageSecondColumnData ?? this.waitStoppageSecondColumnData,
      waitStoppageThirdColumnData:
          waitStoppageThirdColumnData ?? this.waitStoppageThirdColumnData,
      waitStoppageFourthColumnData:
          waitStoppageFourthColumnData ?? this.waitStoppageFourthColumnData,
      waitStoppageFifthColumnData:
          waitStoppageFifthColumnData ?? this.waitStoppageFifthColumnData,
      notCheckEnd: notCheckEnd ?? this.notCheckEnd,
    );
  }
}
