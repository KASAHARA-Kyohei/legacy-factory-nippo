import 'package:aggregate/component/base_button.dart';
import 'package:aggregate/component/base_text_field.dart';
import 'package:aggregate/component/data_view_container.dart';
import 'package:aggregate/component/report/ng_data_screen.dart';
import 'package:aggregate/importer.dart';
import 'package:aggregate/notifiers/cumulative_production_notifier.dart';
import 'package:aggregate/notifiers/defective_notifier.dart';
import 'package:aggregate/notifiers/handle_notifier.dart';
import 'package:aggregate/notifiers/ng_data_notifier.dart';
import 'package:aggregate/notifiers/part_notifier.dart';
import 'package:aggregate/notifiers/report_notifier.dart';
import '../component/base_number_insert_text_field.dart';
import '../component/base_text.dart';
import '../component/dropdown_list/column_dropdown.dart';
import '../component/get_ng_count_button.dart';

// ignore: must_be_immutable
class DataViewScreen extends ConsumerWidget {
  DataViewScreen(
      this.sectionData, this.partData, this.ctData, this.utilizationData,
      {Key? key})
      : super(key: key);
  final String partData;
  final String sectionData;
  final String ctData;
  final String utilizationData;

  TextEditingController detailController = TextEditingController();
  TextEditingController remarksController = TextEditingController();
  TextEditingController defectiveController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final deviceHeight = MediaQuery.of(context).size.height;
    final deviceWidth = MediaQuery.of(context).size.width;
    final defectiveData = ref.watch(defectiveProvider);
    final reportData = ref.watch(reportProvider);
    final ngData = ref.watch(ngProvider);
    final handleData = ref.watch(handleProvider);
    final cumulativeData = ref.watch(cumulativeProvider);
    final partDataProvider = ref.watch(partProvider);
    // 以下で入力画面のテキストフィールドの最大値のみを取得し、変数定義
    final divisor = [
      int.tryParse(cumulativeData.firstController.text) ?? 0,
      int.tryParse(cumulativeData.secondController.text) ?? 0,
      int.tryParse(cumulativeData.thirdController.text) ?? 0,
      int.tryParse(cumulativeData.fourthController.text) ?? 0,
      int.tryParse(cumulativeData.firstOverController.text) ?? 0,
      int.tryParse(cumulativeData.secondOverController.text) ?? 0,
      int.tryParse(cumulativeData.thirdOverController.text) ?? 0,
    ].reduce((value, element) => value > element ? value : element);

    final ngRatioResult = divisor != 0
        ? '${(((ngData.firstColumnOutProcess + ngData.firstColumnInProcess) / (divisor + ngData.firstColumnInProcess)) * 100).toStringAsFixed(1)}%'
        : '0%';

    final divisor2 = [
      int.tryParse(cumulativeData.firstController2.text) ?? 0,
      int.tryParse(cumulativeData.secondController2.text) ?? 0,
      int.tryParse(cumulativeData.thirdController2.text) ?? 0,
      int.tryParse(cumulativeData.fourthController2.text) ?? 0,
      int.tryParse(cumulativeData.firstOverController2.text) ?? 0,
      int.tryParse(cumulativeData.secondOverController2.text) ?? 0,
      int.tryParse(cumulativeData.thirdOverController2.text) ?? 0,
    ].reduce((value, element) => value > element ? value : element);

    final ngRatioResult2 = divisor2 != 0
        ? '${(((ngData.secondColumnOutProcess + ngData.secondColumnInProcess) / (divisor2 + ngData.secondColumnInProcess)) * 100).toStringAsFixed(1)}%'
        : '0%';

    final divisor3 = [
      int.tryParse(cumulativeData.firstController3.text) ?? 0,
      int.tryParse(cumulativeData.secondController3.text) ?? 0,
      int.tryParse(cumulativeData.thirdController3.text) ?? 0,
      int.tryParse(cumulativeData.fourthController3.text) ?? 0,
      int.tryParse(cumulativeData.firstOverController3.text) ?? 0,
      int.tryParse(cumulativeData.secondOverController3.text) ?? 0,
      int.tryParse(cumulativeData.thirdOverController3.text) ?? 0,
    ].reduce((value, element) => value > element ? value : element);

    final ngRatioResult3 = divisor3 != 0
        ? '${(((ngData.thirdColumnOutProcess + ngData.thirdColumnInProcess) / (divisor3 + ngData.thirdColumnInProcess)) * 100).toStringAsFixed(1)}%'
        : '0%';

    final divisor4 = [
      int.tryParse(cumulativeData.firstController4.text) ?? 0,
      int.tryParse(cumulativeData.secondController4.text) ?? 0,
      int.tryParse(cumulativeData.thirdController4.text) ?? 0,
      int.tryParse(cumulativeData.fourthController4.text) ?? 0,
      int.tryParse(cumulativeData.firstOverController4.text) ?? 0,
      int.tryParse(cumulativeData.secondOverController4.text) ?? 0,
      int.tryParse(cumulativeData.thirdOverController4.text) ?? 0,
    ].reduce((value, element) => value > element ? value : element);

    final ngRatioResult4 = divisor4 != 0
        ? '${(((ngData.fourthColumnOutProcess + ngData.fourthColumnInProcess) / (divisor4 + ngData.fourthColumnInProcess)) * 100).toStringAsFixed(1)}%'
        : '0%';

    final divisor5 = [
      int.tryParse(cumulativeData.firstController5.text) ?? 0,
      int.tryParse(cumulativeData.secondController5.text) ?? 0,
      int.tryParse(cumulativeData.thirdController5.text) ?? 0,
      int.tryParse(cumulativeData.fourthController5.text) ?? 0,
      int.tryParse(cumulativeData.firstOverController5.text) ?? 0,
      int.tryParse(cumulativeData.secondOverController5.text) ?? 0,
      int.tryParse(cumulativeData.thirdOverController5.text) ?? 0,
    ].reduce((value, element) => value > element ? value : element);

    final ngRatioResult5 = divisor5 != 0
        ? '${(((ngData.fifthColumnOutProcess + ngData.fifthColumnInProcess) / (divisor5 + ngData.fifthColumnInProcess)) * 100).toStringAsFixed(1)}%'
        : '0%';
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            children: [
              const Text('出来高'),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DataViewContainer(
                    text: '',
                    width: deviceWidth * 0.13,
                  ),
                  DataViewContainer(
                    text: '総出来高',
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: '工程外不良',
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: 'T・P',
                    width: deviceWidth * 0.05,
                  ),
                  DataViewContainer(
                    text: '工程内不良',
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: '不良率',
                    width: deviceWidth * 0.06,
                  ),
                  DataViewContainer(
                    text: '良品出来高',
                    width: deviceWidth * 0.12,
                  ),
                  DataViewContainer(
                    text: '可動時間',
                    width: deviceWidth * 0.095,
                  ),
                  DataViewContainer(
                    text: '正味可動時間',
                    width: deviceWidth * 0.13,
                  ),
                  DataViewContainer(
                    text: '良品可動率',
                    width: deviceWidth * 0.1,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DataViewContainer(
                    text: partDataProvider.firstColumn,
                    width: deviceWidth * 0.13,
                  ),
                  // 総出来高
                  DataViewContainer(
                    text: divisor
                        .toString(),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: ngData.firstColumnOutProcess.toString(),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: ngData.firstTpColumn.toString(),
                    width: deviceWidth * 0.05,
                  ),
                  DataViewContainer(
                    text: ngData.firstColumnInProcess.toString(),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: ngRatioResult,
                    width: deviceWidth * 0.06,
                  ),
                  // 良品出来高
                  DataViewContainer(
                    text: (divisor - (ngData.firstColumnOutProcess + ngData.firstTpColumn)).toString()
                    ,
                    width: deviceWidth * 0.12,
                  ),
                  // 可動時間
                  DataViewContainer(
                    text: (divisor == 0
                        // 出来高が0なら可動時間を0とする
                        ? '0分'
                        : '${reportData.factoryTodayTime.toString()}分').toString(),
                    width: deviceWidth * 0.095,
                  ),

                  DataViewContainer(
                    text:
                    divisor == 0
                    // 出来高が0なら可動時間を0とする
                        ? '0分' :
                    '${(reportData.factoryTodayTime) - (handleData.plannedOutageFirstColumnData.isEmpty
                        ? 0
                        : (handleData.plannedOutageFirstColumnData.reduce((value, element) => value + element) ~/ 60))}分'
                    ,
                    width: deviceWidth * 0.13,
                  ),
                  DataViewContainer(
                    text: '${((((divisor)
                        - (ngData.firstColumnOutProcess + ngData.firstTpColumn))
                        * double.parse(ctData) / ((reportData.factoryTodayTime)
                        - (handleData.plannedOutageFirstColumnData.isEmpty
                            ? 0 : (handleData.plannedOutageFirstColumnData.reduce((value, element)
                        => value + element) ~/ 60)))) * 100).toStringAsFixed(1)}%',
                    width: deviceWidth * 0.1,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DataViewContainer(
                    text: partDataProvider.secondColumn,
                    width: deviceWidth * 0.13,
                  ),
                  // 総出来高
                  DataViewContainer(
                    text: divisor2
                        .toString(),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: ngData.secondColumnOutProcess.toString(),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: ngData.secondTpColumn.toString(),
                    width: deviceWidth * 0.05,
                  ),
                  DataViewContainer(
                    text: ngData.secondColumnInProcess.toString(),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: ngRatioResult2,
                    width: deviceWidth * 0.06,
                  ),
                  // 良品出来高
                  DataViewContainer(
                    text: ((divisor2) - (ngData.secondColumnOutProcess + ngData.secondTpColumn)).toString()
                    ,
                    width: deviceWidth * 0.12,
                  ),
                  DataViewContainer(
                    text: (divisor2 == 0
                        // 出来高が0なら可動時間を0とする
                        ? '0分'
                        : '${reportData.factoryTodayTime.toString()}分').toString(),
                    width: deviceWidth * 0.095,
                  ),
                  DataViewContainer(
                    text:
                    divisor2 == 0
                    // 出来高が0なら可動時間を0とする
                        ? '0分' :
                    '${(reportData.factoryTodayTime) - (handleData.plannedOutageSecondColumnData.isEmpty
                        ? 0
                        : (handleData.plannedOutageSecondColumnData.reduce((value, element) => value + element) ~/ 60))}分'
                    ,
                    width: deviceWidth * 0.13,
                  ),
                  DataViewContainer(
                    text: '${((((divisor2)
                        - (ngData.secondColumnOutProcess + ngData.secondTpColumn))
                        * double.parse(ctData) / ((reportData.factoryTodayTime)
                        - (handleData.plannedOutageSecondColumnData.isEmpty
                            ? 0 : (handleData.plannedOutageSecondColumnData.reduce((value, element)
                        => value + element) ~/ 60)))) * 100).toStringAsFixed(1)}%',
                    width: deviceWidth * 0.1,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DataViewContainer(
                    text: partDataProvider.thirdColumn,
                    width: deviceWidth * 0.13,
                  ),
                  // 総出来高
                  DataViewContainer(
                    text: divisor3
                        .toString(),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: ngData.thirdColumnOutProcess.toString(),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: ngData.thirdTpColumn.toString(),
                    width: deviceWidth * 0.05,
                  ),
                  DataViewContainer(
                    text: ngData.thirdColumnInProcess.toString(),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: ngRatioResult3,
                    width: deviceWidth * 0.06,
                  ),
                  // 良品出来高
                  DataViewContainer(
                    text: ((divisor3) - (ngData.thirdColumnOutProcess + ngData.thirdTpColumn)).toString()
                    ,
                    width: deviceWidth * 0.12,
                  ),
                  DataViewContainer(
                    text: (divisor3 == 0
                        // 出来高が0なら可動時間を0とする
                        ? '0分'
                        : '${reportData.factoryTodayTime.toString()}分').toString(),
                    width: deviceWidth * 0.095,
                  ),
                  DataViewContainer(
                    text:
                    divisor3 == 0
                    // 出来高が0なら可動時間を0とする
                        ? '0分' :
                    '${(reportData.factoryTodayTime) - (handleData.plannedOutageThirdColumnData.isEmpty
                        ? 0
                        : (handleData.plannedOutageThirdColumnData.reduce((value, element) => value + element) ~/ 60))}分'
                    ,
                    width: deviceWidth * 0.13,
                  ),
                  DataViewContainer(
                    text: '${((((divisor3)
                        - (ngData.thirdColumnOutProcess + ngData.thirdTpColumn))
                        * double.parse(ctData) / ((reportData.factoryTodayTime)
                        - (handleData.plannedOutageThirdColumnData.isEmpty
                            ? 0 : (handleData.plannedOutageThirdColumnData.reduce((value, element)
                        => value + element) ~/ 60)))) * 100).toStringAsFixed(1)}%',
                    width: deviceWidth * 0.1,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DataViewContainer(
                    text: partDataProvider.fourthColumn,
                    width: deviceWidth * 0.13,
                  ),
                  // 総出来高
                  DataViewContainer(
                    text: divisor4
                        .toString(),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: ngData.fourthColumnOutProcess.toString(),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: ngData.fourthTpColumn.toString(),
                    width: deviceWidth * 0.05,
                  ),
                  DataViewContainer(
                    text: ngData.fourthColumnInProcess.toString(),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: ngRatioResult4,
                    width: deviceWidth * 0.06,
                  ),
                  // 良品出来高
                  DataViewContainer(
                    text: ((divisor4) - (ngData.fourthColumnOutProcess + ngData.fourthTpColumn)).toString()
                    ,
                    width: deviceWidth * 0.12,
                  ),
                  DataViewContainer(
                    text: (divisor4 == 0
                        // 出来高が0なら可動時間を0とする
                        ? '0分'
                        : '${reportData.factoryTodayTime.toString()}分').toString(),
                    width: deviceWidth * 0.095,
                  ),
                  DataViewContainer(
                    text:
                    divisor4 == 0
                    // 出来高が0なら可動時間を0とする
                        ? '0分' :
                    '${(reportData.factoryTodayTime) - (handleData.plannedOutageFourthColumnData.isEmpty
                        ? 0
                        : (handleData.plannedOutageFourthColumnData.reduce((value, element) => value + element) ~/ 60))}分'
                    ,
                    width: deviceWidth * 0.13,
                  ),
                  DataViewContainer(
                    text: '${((((divisor4)
                        - (ngData.fourthColumnOutProcess + ngData.fourthTpColumn))
                        * double.parse(ctData) / ((reportData.factoryTodayTime)
                        - (handleData.plannedOutageFourthColumnData.isEmpty
                            ? 0 : (handleData.plannedOutageFourthColumnData.reduce((value, element)
                        => value + element) ~/ 60)))) * 100).toStringAsFixed(1)}%',
                    width: deviceWidth * 0.1,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DataViewContainer(
                    text: partDataProvider.fifthColumn,
                    width: deviceWidth * 0.13,
                  ),
                  // 総出来高
                  DataViewContainer(
                    text: divisor5
                        .toString(),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: ngData.fifthColumnOutProcess.toString(),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: ngData.fifthTpColumn.toString(),
                    width: deviceWidth * 0.05,
                  ),
                  DataViewContainer(
                    text: ngData.fifthColumnInProcess.toString(),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: ngRatioResult5,
                    width: deviceWidth * 0.06,
                  ),
                  // 良品出来高
                  DataViewContainer(
                    text: ((divisor5) - (ngData.fifthColumnOutProcess + ngData.fifthTpColumn)).toString()
                    ,
                    width: deviceWidth * 0.12,
                  ),
                  DataViewContainer(
                    text: (divisor5 == 0
                        // 出来高が0なら可動時間を0とする
                        ? '0分'
                        : '${reportData.factoryTodayTime.toString()}分').toString(),
                    width: deviceWidth * 0.095,
                  ),
                  DataViewContainer(
                    text:
                    divisor5 == 0
                    // 出来高が0なら可動時間を0とする
                        ? '0分' :
                    '${(reportData.factoryTodayTime) - (handleData.plannedOutageFifthColumnData.isEmpty
                        ? 0
                        : (handleData.plannedOutageFifthColumnData.reduce((value, element) => value + element) ~/ 60))}分'
                    ,
                    width: deviceWidth * 0.13,
                  ),
                  DataViewContainer(
                    text: '${((((divisor5)
                        - (ngData.fifthColumnOutProcess + ngData.fifthTpColumn))
                        * double.parse(ctData) / ((reportData.factoryTodayTime)
                        - (handleData.plannedOutageFifthColumnData.isEmpty
                            ? 0 : (handleData.plannedOutageFifthColumnData.reduce((value, element)
                        => value + element) ~/ 60)))) * 100).toStringAsFixed(1)}%',
                    width: deviceWidth * 0.1,
                  ),
                ],
              ),
              const SizedBox(
                height: 30,
              ),
              const Text('非稼働要因'),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DataViewContainer(
                    text: '',
                    width: deviceWidth * 0.13,
                  ),
                  DataViewContainer(
                    text: '非稼働時間',
                    width: deviceWidth * 0.1,
                  ),
                  DataViewContainer(
                    text: '計画停止',
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: '頻発停止',
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: '刃具交換',
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: '品質対応',
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: '自主点検・修理',
                    width: deviceWidth * 0.12,
                  ),
                  DataViewContainer(
                    text: '保全修理',
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: '待ち',
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: '合計',
                    width: deviceWidth * 0.08,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DataViewContainer(
                    text: partDataProvider.firstColumn,
                    width: deviceWidth * 0.13,
                  ),
                  DataViewContainer(
                    text: (
                        (handleData.frequentStoppageFirstColumnData.isEmpty ? 0.0 : handleData.frequentStoppageFirstColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.toolChangeStoppageFirstColumnData.isEmpty ? 0.0 : handleData.toolChangeStoppageFirstColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.qualityResponseTimeFirstColumnData.isEmpty ? 0.0 : handleData.qualityResponseTimeFirstColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.pmTimeFirstColumnData.isEmpty ? 0.0 : handleData.pmTimeFirstColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.maintenanceRepairStoppageFirstColumnData.isEmpty ? 0.0 : handleData.maintenanceRepairStoppageFirstColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.waitStoppageFirstColumnData.isEmpty ? 0.0 : handleData.waitStoppageFirstColumnData.reduce((value, element) => value + element) / 60.0)
                    ).toStringAsFixed(1),
                    width: deviceWidth * 0.1,
                  ),
                  DataViewContainer(
                    text: handleData.plannedOutageFirstColumnData.isEmpty
                        ? "0"
                        : (handleData.plannedOutageFirstColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.frequentStoppageFirstColumnData.isEmpty
                        ? "0"
                        : (handleData.frequentStoppageFirstColumnData
                                    .reduce((value, element) => value + element) /
                                60)
                            .toDouble()
                            .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.toolChangeStoppageFirstColumnData.isEmpty
                        ? "0"
                        : (handleData.toolChangeStoppageFirstColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.qualityResponseTimeFirstColumnData.isEmpty
                        ? "0"
                        : (handleData.qualityResponseTimeFirstColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.pmTimeFirstColumnData.isEmpty
                        ? "0"
                        : (handleData.pmTimeFirstColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.12,
                  ),
                  DataViewContainer(
                    text: handleData.maintenanceRepairStoppageFirstColumnData.isEmpty
                        ? "0"
                        : (handleData.maintenanceRepairStoppageFirstColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.waitStoppageFirstColumnData.isEmpty
                        ? "0"
                        : (handleData.waitStoppageFirstColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: (
                        (handleData.frequentStoppageFirstColumnData.isEmpty ? 0.0 : handleData.frequentStoppageFirstColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.toolChangeStoppageFirstColumnData.isEmpty ? 0.0 : handleData.toolChangeStoppageFirstColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.qualityResponseTimeFirstColumnData.isEmpty ? 0.0 : handleData.qualityResponseTimeFirstColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.pmTimeFirstColumnData.isEmpty ? 0.0 : handleData.pmTimeFirstColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.maintenanceRepairStoppageFirstColumnData.isEmpty ? 0.0 : handleData.maintenanceRepairStoppageFirstColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.waitStoppageFirstColumnData.isEmpty ? 0.0 : handleData.waitStoppageFirstColumnData.reduce((value, element) => value + element) / 60.0)
                    ).toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DataViewContainer(
                    text: partDataProvider.secondColumn,
                    width: deviceWidth * 0.13,
                  ),
                  DataViewContainer(
                    text: (
                        (handleData.frequentStoppageSecondColumnData.isEmpty ? 0.0 : handleData.frequentStoppageSecondColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.toolChangeStoppageSecondColumnData.isEmpty ? 0.0 : handleData.toolChangeStoppageSecondColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.qualityResponseTimeSecondColumnData.isEmpty ? 0.0 : handleData.qualityResponseTimeSecondColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.pmTimeSecondColumnData.isEmpty ? 0.0 : handleData.pmTimeSecondColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.maintenanceRepairStoppageSecondColumnData.isEmpty ? 0.0 : handleData.maintenanceRepairStoppageSecondColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.waitStoppageSecondColumnData.isEmpty ? 0.0 : handleData.waitStoppageSecondColumnData.reduce((value, element) => value + element) / 60.0)
                    ).toStringAsFixed(1),
                    width: deviceWidth * 0.1,
                  ),
                  DataViewContainer(
                    text: handleData.plannedOutageSecondColumnData.isEmpty
                        ? "0"
                        : (handleData.plannedOutageSecondColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.frequentStoppageSecondColumnData.isEmpty
                        ? "0"
                        : (handleData.frequentStoppageSecondColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.toolChangeStoppageSecondColumnData.isEmpty
                        ? "0"
                        : (handleData.toolChangeStoppageSecondColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.qualityResponseTimeSecondColumnData.isEmpty
                        ? "0"
                        : (handleData.qualityResponseTimeSecondColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.pmTimeSecondColumnData.isEmpty
                        ? "0"
                        : (handleData.pmTimeSecondColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.12,
                  ),
                  DataViewContainer(
                    text: handleData.maintenanceRepairStoppageSecondColumnData.isEmpty
                        ? "0"
                        : (handleData.maintenanceRepairStoppageSecondColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.waitStoppageSecondColumnData.isEmpty
                        ? "0"
                        : (handleData.waitStoppageSecondColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: (
                        (handleData.frequentStoppageSecondColumnData.isEmpty ? 0.0 : handleData.frequentStoppageSecondColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.toolChangeStoppageSecondColumnData.isEmpty ? 0.0 : handleData.toolChangeStoppageSecondColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.qualityResponseTimeSecondColumnData.isEmpty ? 0.0 : handleData.qualityResponseTimeSecondColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.pmTimeSecondColumnData.isEmpty ? 0.0 : handleData.pmTimeSecondColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.maintenanceRepairStoppageSecondColumnData.isEmpty ? 0.0 : handleData.maintenanceRepairStoppageSecondColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.waitStoppageSecondColumnData.isEmpty ? 0.0 : handleData.waitStoppageSecondColumnData.reduce((value, element) => value + element) / 60.0)
                    ).toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DataViewContainer(
                    text: partDataProvider.thirdColumn,
                    width: deviceWidth * 0.13,
                  ),
                  DataViewContainer(
                    text: (
                        (handleData.frequentStoppageThirdColumnData.isEmpty ? 0.0 : handleData.frequentStoppageThirdColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.toolChangeStoppageThirdColumnData.isEmpty ? 0.0 : handleData.toolChangeStoppageThirdColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.qualityResponseTimeThirdColumnData.isEmpty ? 0.0 : handleData.qualityResponseTimeThirdColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.pmTimeThirdColumnData.isEmpty ? 0.0 : handleData.pmTimeThirdColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.maintenanceRepairStoppageThirdColumnData.isEmpty ? 0.0 : handleData.maintenanceRepairStoppageThirdColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.waitStoppageThirdColumnData.isEmpty ? 0.0 : handleData.waitStoppageThirdColumnData.reduce((value, element) => value + element) / 60.0)
                    ).toStringAsFixed(1),
                    width: deviceWidth * 0.1,
                  ),
                  DataViewContainer(
                    text: handleData.plannedOutageThirdColumnData.isEmpty
                        ? "0"
                        : (handleData.plannedOutageThirdColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.frequentStoppageThirdColumnData.isEmpty
                        ? "0"
                        : (handleData.frequentStoppageThirdColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.toolChangeStoppageThirdColumnData.isEmpty
                        ? "0"
                        : (handleData.toolChangeStoppageThirdColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.qualityResponseTimeThirdColumnData.isEmpty
                        ? "0"
                        : (handleData.qualityResponseTimeThirdColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.pmTimeThirdColumnData.isEmpty
                        ? "0"
                        : (handleData.pmTimeThirdColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.12,
                  ),
                  DataViewContainer(
                    text: handleData.maintenanceRepairStoppageThirdColumnData.isEmpty
                        ? "0"
                        : (handleData.maintenanceRepairStoppageThirdColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.waitStoppageThirdColumnData.isEmpty
                        ? "0"
                        : (handleData.waitStoppageThirdColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: (
                        (handleData.frequentStoppageThirdColumnData.isEmpty ? 0.0 : handleData.frequentStoppageThirdColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.toolChangeStoppageThirdColumnData.isEmpty ? 0.0 : handleData.toolChangeStoppageThirdColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.qualityResponseTimeThirdColumnData.isEmpty ? 0.0 : handleData.qualityResponseTimeThirdColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.pmTimeThirdColumnData.isEmpty ? 0.0 : handleData.pmTimeThirdColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.maintenanceRepairStoppageThirdColumnData.isEmpty ? 0.0 : handleData.maintenanceRepairStoppageThirdColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.waitStoppageThirdColumnData.isEmpty ? 0.0 : handleData.waitStoppageThirdColumnData.reduce((value, element) => value + element) / 60.0)
                    ).toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DataViewContainer(
                    text: partDataProvider.fourthColumn,
                    width: deviceWidth * 0.13,
                  ),
                  DataViewContainer(
                    text: (
                        (handleData.frequentStoppageFourthColumnData.isEmpty ? 0.0 : handleData.frequentStoppageFourthColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.toolChangeStoppageFourthColumnData.isEmpty ? 0.0 : handleData.toolChangeStoppageFourthColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.qualityResponseTimeFourthColumnData.isEmpty ? 0.0 : handleData.qualityResponseTimeFourthColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.pmTimeFourthColumnData.isEmpty ? 0.0 : handleData.pmTimeFourthColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.maintenanceRepairStoppageFourthColumnData.isEmpty ? 0.0 : handleData.maintenanceRepairStoppageFourthColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.waitStoppageFourthColumnData.isEmpty ? 0.0 : handleData.waitStoppageFourthColumnData.reduce((value, element) => value + element) / 60.0)
                    ).toStringAsFixed(1),
                    width: deviceWidth * 0.1,
                  ),
                  DataViewContainer(
                    text: handleData.plannedOutageFourthColumnData.isEmpty
                        ? "0"
                        : (handleData.plannedOutageFourthColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.frequentStoppageFourthColumnData.isEmpty
                        ? "0"
                        : (handleData.frequentStoppageFourthColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.toolChangeStoppageFourthColumnData.isEmpty
                        ? "0"
                        : (handleData.toolChangeStoppageFourthColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.qualityResponseTimeFourthColumnData.isEmpty
                        ? "0"
                        : (handleData.qualityResponseTimeFourthColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.pmTimeFourthColumnData.isEmpty
                        ? "0"
                        : (handleData.pmTimeFourthColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.12,
                  ),
                  DataViewContainer(
                    text: handleData.maintenanceRepairStoppageFourthColumnData.isEmpty
                        ? "0"
                        : (handleData.maintenanceRepairStoppageFourthColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.waitStoppageFourthColumnData.isEmpty
                        ? "0"
                        : (handleData.waitStoppageFourthColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: (
                        (handleData.frequentStoppageFourthColumnData.isEmpty ? 0.0 : handleData.frequentStoppageFourthColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.toolChangeStoppageFourthColumnData.isEmpty ? 0.0 : handleData.toolChangeStoppageFourthColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.qualityResponseTimeFourthColumnData.isEmpty ? 0.0 : handleData.qualityResponseTimeFourthColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.pmTimeFourthColumnData.isEmpty ? 0.0 : handleData.pmTimeFourthColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.maintenanceRepairStoppageFourthColumnData.isEmpty ? 0.0 : handleData.maintenanceRepairStoppageFourthColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.waitStoppageFourthColumnData.isEmpty ? 0.0 : handleData.waitStoppageFourthColumnData.reduce((value, element) => value + element) / 60.0)
                    ).toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DataViewContainer(
                    text: partDataProvider.fifthColumn,
                    width: deviceWidth * 0.13,
                  ),
                  DataViewContainer(
                    text: (
                        (handleData.frequentStoppageFifthColumnData.isEmpty ? 0.0 : handleData.frequentStoppageFifthColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.toolChangeStoppageFifthColumnData.isEmpty ? 0.0 : handleData.toolChangeStoppageFifthColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.qualityResponseTimeFifthColumnData.isEmpty ? 0.0 : handleData.qualityResponseTimeFifthColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.pmTimeFifthColumnData.isEmpty ? 0.0 : handleData.pmTimeFifthColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.maintenanceRepairStoppageFifthColumnData.isEmpty ? 0.0 : handleData.maintenanceRepairStoppageFifthColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.waitStoppageFifthColumnData.isEmpty ? 0.0 : handleData.waitStoppageFifthColumnData.reduce((value, element) => value + element) / 60.0)
                    ).toStringAsFixed(1),
                    width: deviceWidth * 0.1,
                  ),
                  DataViewContainer(
                    text: handleData.plannedOutageFifthColumnData.isEmpty
                        ? "0"
                        : (handleData.plannedOutageFifthColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.frequentStoppageFifthColumnData.isEmpty
                        ? "0"
                        : (handleData.frequentStoppageFifthColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.toolChangeStoppageFifthColumnData.isEmpty
                        ? "0"
                        : (handleData.toolChangeStoppageFifthColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.qualityResponseTimeFifthColumnData.isEmpty
                        ? "0"
                        : (handleData.qualityResponseTimeFifthColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.pmTimeFifthColumnData.isEmpty
                        ? "0"
                        : (handleData.pmTimeFifthColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.12,
                  ),
                  DataViewContainer(
                    text: handleData.maintenanceRepairStoppageFifthColumnData.isEmpty
                        ? "0"
                        : (handleData.maintenanceRepairStoppageFifthColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: handleData.waitStoppageFifthColumnData.isEmpty
                        ? "0"
                        : (handleData.waitStoppageFifthColumnData
                        .reduce((value, element) => value + element) /
                        60)
                        .toDouble()
                        .toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                  DataViewContainer(
                    text: (
                        (handleData.frequentStoppageFifthColumnData.isEmpty ? 0.0 : handleData.frequentStoppageFifthColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.toolChangeStoppageFifthColumnData.isEmpty ? 0.0 : handleData.toolChangeStoppageFifthColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.qualityResponseTimeFifthColumnData.isEmpty ? 0.0 : handleData.qualityResponseTimeFifthColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.pmTimeFifthColumnData.isEmpty ? 0.0 : handleData.pmTimeFifthColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.maintenanceRepairStoppageFifthColumnData.isEmpty ? 0.0 : handleData.maintenanceRepairStoppageFifthColumnData.reduce((value, element) => value + element) / 60.0) +
                            (handleData.waitStoppageFifthColumnData.isEmpty ? 0.0 : handleData.waitStoppageFifthColumnData.reduce((value, element) => value + element) / 60.0)
                    ).toStringAsFixed(1),
                    width: deviceWidth * 0.08,
                  ),
                ],
              ),
              const SizedBox(
                height: 30,
              ),
              const Text('不良内容内訳'),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   children: const [
              //     DataViewContainer(
              //       text: '不良発生内容',
              //       width: 360,
              //     ),
              //     DataViewContainer(
              //       text: '発見工程',
              //       width: 80,
              //     ),
              //     DataViewContainer(
              //       text: '工程',
              //       width: 60,
              //     ),
              //     DataViewContainer(
              //       text: '不良数',
              //       width: 60,
              //     ),
              //     DataViewContainer(
              //       text: '備考',
              //       width: 260,
              //     ),
              //   ],
              // ),
              NgDataScreen(partData, sectionData),
              const SizedBox(
                height: 30,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  BaseTextField(
                      keybordType: TextInputType.text,
                      controller: detailController,
                      color: Colors.white,
                      borderColor: Colors.black45,
                      hintText: '不良発生内容',
                      widthRate: 0.18),
                  const SizedBox(
                    width: 10,
                  ),
                  const ColumnDropdownData(),
                  const SizedBox(
                    width: 10,
                  ),
                  DropdownButton(
                      underline: Container(
                        height: 2,
                        color: Colors.black45,
                      ),
                      elevation: 16,
                      value: defectiveData.checkOrMachine,
                      items: const [
                        DropdownMenuItem(
                            value: '未選択',
                            child: BaseText(
                              text: '加工or目視',
                              size: 12,
                            )),
                        DropdownMenuItem(
                            value: '加工',
                            child: BaseText(
                              text: '加工',
                              size: 12,
                            )),
                        DropdownMenuItem(
                            value: '目視',
                            child: BaseText(
                              text: '目視',
                              size: 12,
                            )),
                      ],
                      onChanged: (String? value) async {
                        final defectiveNotifier =
                            ref.read(defectiveProvider.notifier);
                        defectiveNotifier.checkOrMachineChange(value: value!);
                      }),
                  const SizedBox(
                    width: 10,
                  ),
                  DropdownButton(
                      underline: Container(
                        height: 2,
                        color: Colors.black45,
                      ),
                      elevation: 16,
                      value: defectiveData.factoryProcess,
                      items: const [
                        DropdownMenuItem(
                            value: '未選択',
                            child: BaseText(
                              text: '工程を選択',
                              size: 12,
                            )),
                        DropdownMenuItem(
                            value: '工程外不良',
                            child: BaseText(
                              text: '工程外不良',
                              size: 12,
                            )),
                        DropdownMenuItem(
                            value: '工程内不良',
                            child: BaseText(
                              text: '工程内不良',
                              size: 12,
                            )),
                        DropdownMenuItem(
                            value: 'T・P',
                            child: BaseText(
                              text: 'T・P',
                              size: 12,
                            )),
                      ],
                      onChanged: (String? value) async {
                        final defectiveNotifier =
                            ref.read(defectiveProvider.notifier);
                        defectiveNotifier.factoryProcessChange(value: value!);
                      }),
                  const SizedBox(
                    width: 10,
                  ),
                  BaseNumberInsertTextField(
                      keybordType: TextInputType.number,
                      controller: defectiveController,
                      color: Colors.white,
                      borderColor: Colors.black45,
                      widthRate: 0.1,
                      heightRate: 0.035, text: '不良数',),
                  // BaseTextField(
                  //     keybordType: TextInputType.number,
                  //     controller: defectiveController,
                  //     color: Colors.white,
                  //     borderColor: Colors.black45,
                  //     hintText: '不良数',
                  //     widthRate: 0.1),
                  const SizedBox(
                    width: 10,
                  ),
                  BaseTextField(
                      keybordType: TextInputType.text,
                      controller: remarksController,
                      color: Colors.white,
                      borderColor: Colors.black45,
                      hintText: '備考',
                      widthRate: 0.15),
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              BaseButton(
                  onPressed: () async {
                    final ngNotifier = ref.watch(ngProvider.notifier);
                    await ngNotifier.sendData(
                        context: context,
                        section: sectionData,
                        part: partData,
                        date:
                            '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
                        amPm: reportData.amOrPmSelectedValue,
                        shift: reportData.shiftSelectedValue,
                        detail: detailController.text,
                        discoveryProcess: defectiveData.checkOrMachine,
                        process: defectiveData.factoryProcess,
                        ngCount: defectiveController.text,
                        remarks: remarksController.text,
                        cellAndModel: ngData.ngProcessSelectedValue);
                    await ngNotifier.getNgData(
                        section: sectionData,
                        part: partData,
                        date:
                            '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
                        amPm: reportData.amOrPmSelectedValue,
                        shift: reportData.shiftSelectedValue);
                  },
                  widthRate: 0.2,
                  color: Colors.indigo,
                  text: '不良データ送信'),
              const SizedBox(
                height: 10,
              ),
              NgCountGetButton(
                  sectionData: sectionData,
                  partData: partData,
                  reportData: reportData,
                  partDataProvider: partDataProvider),
            ],
          ),
        ),
      ),
    );
  }
}
