import 'package:aggregate/component/base_button.dart';
import 'package:aggregate/component/base_text_field.dart';
import 'package:aggregate/model/save_model.dart';
import 'package:aggregate/model/table_model.dart';
import 'package:aggregate/model/target_model.dart';
import '../component/graph_border.dart';
import '../importer.dart';

class ChartAndTable extends ConsumerWidget {
  // グラフタイトルのラベル書式

  ChartAndTable(this.partData, this.sectionData, {super.key});
  // final TextStyle _labelStyle =
  // const TextStyle(fontSize: 16, fontWeight: FontWeight.w800);
  final String partData;
  final String sectionData;
  TextEditingController targetController = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final TableModel tableModel = ref.watch(tableProvider);
    final TargetModel targetModel = ref.watch(targetProvider);
    final SaveModel saveModel = ref.watch(saveProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text('$sectionData/$partData生産出来高'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // グラフのコードは一旦避難
              // ここからテーブル
              Row(
                children: [
                  Text(
                      '選択年月:${tableModel.selectedDate.year}/${tableModel.selectedDate.month}'),
                  const Text(' 年：'),
                  DropdownButton(
                      value: tableModel.yearSelectedValue,
                      items: const [
                        DropdownMenuItem(value: '2023', child: Text('2023')),
                        DropdownMenuItem(value: '2024', child: Text('2024')),
                        DropdownMenuItem(value: '2025', child: Text('2025')),
                        DropdownMenuItem(value: '2026', child: Text('2026')),
                        DropdownMenuItem(value: '2027', child: Text('2027')),
                      ],
                      onChanged: (String? value) {
                        tableModel.dropYearChange(value: value!);
                      }),
                  const Text(' 月：'),
                  DropdownButton(
                      value: tableModel.monthSelectedValue,
                      items: const [
                        DropdownMenuItem(value: '1', child: Text('1')),
                        DropdownMenuItem(value: '2', child: Text('2')),
                        DropdownMenuItem(value: '3', child: Text('3')),
                        DropdownMenuItem(value: '4', child: Text('4')),
                        DropdownMenuItem(value: '5', child: Text('5')),
                        DropdownMenuItem(value: '6', child: Text('6')),
                        DropdownMenuItem(value: '7', child: Text('7')),
                        DropdownMenuItem(value: '8', child: Text('8')),
                        DropdownMenuItem(value: '9', child: Text('9')),
                        DropdownMenuItem(value: '10', child: Text('10')),
                        DropdownMenuItem(value: '11', child: Text('11')),
                        DropdownMenuItem(value: '12', child: Text('12')),
                      ],
                      onChanged: (String? value) {
                        tableModel.dropMonthChange(value: value!);
                      }),
                  BaseButton(
                      onPressed: () async {
                        // 選択した年月を関数に送って対応した日の一覧をリストへ格納
                        await tableModel.getYearMonth(
                            year: int.parse(tableModel.yearSelectedValue),
                            month: int.parse(tableModel.monthSelectedValue));
                        // 昼勤のデータを取得
                        await tableModel.getAmDataToList(
                            section: sectionData,
                            part: partData,
                            amPm: '昼',
                            year: int.parse(tableModel.yearSelectedValue),
                            month: int.parse(tableModel.monthSelectedValue));
                        await tableModel.getPmDataToList(
                            section: sectionData,
                            part: partData,
                            amPm: '夜',
                            year: int.parse(tableModel.yearSelectedValue),
                            month: int.parse(tableModel.monthSelectedValue));
                        await tableModel.cumulativeOkCount();
                        await targetModel.getYearMonth(
                            year: int.parse(tableModel.yearSelectedValue),
                            month: int.parse(tableModel.monthSelectedValue));
                        await targetModel.getTargetDataToList(
                            section: sectionData,
                            part: partData,
                            year: DateTime.now().year,
                            month: DateTime.now().month);
                      },
                      widthRate: 0.3,
                      color: Colors.blueAccent,
                      text: '更新')
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        GraphBorderText(text: ''),
                        GraphBorderStepColumn(
                          text: '総数',
                          step: 3,
                        ),
                        GraphBorderStepColumn(
                          text: '良品数',
                          step: 6,
                        ),
                        GraphBorderStepColumn(
                          text: 'NG数',
                          step: 3,
                        ),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        GraphBorderText(
                          text: '月日',
                        ),
                        // GraphBorder(text: '総数',),
                        GraphBorderText(
                          text: '昼',
                        ),
                        GraphBorderText(
                          text: '夜',
                        ),
                        GraphBorderText(
                          text: '合計',
                        ),
                        // GraphBorder(text: '良品数',),
                        GraphBorderText(
                          text: '昼',
                        ),
                        GraphBorderText(
                          text: '夜',
                        ),
                        GraphBorderText(
                          text: '合計',
                        ),
                        GraphBorderText(
                          text: '累計',
                        ),
                        GraphBorderText(
                          text: '目標',
                        ),
                        GraphBorderText(
                          text: '差',
                        ),
                        // GraphBorder(text: 'NG数',),
                        GraphBorderText(
                          text: '昼',
                        ),
                        GraphBorderText(
                          text: '夜',
                        ),
                        GraphBorderText(
                          text: '合計',
                        ),
                      ],
                    ),
                    for (int i = 0; i < tableModel.monthList.length; i++) ...{
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // 日付データ
                          GraphBorderText(
                            text: tableModel.monthList[i]
                                .toString()
                                .substring(5, 10),
                          ),
                          // 昼の総数
                          GraphBorderText(
                            text: tableModel.totalAmData[i].toString(),
                          ),
                          // 夜の総数
                          GraphBorderText(
                            text: tableModel.totalPmData[i].toString(),
                          ),
                          // 昼と夜の総数合計
                          GraphBorderText(
                            text: (tableModel.totalAmData[i] +
                                    tableModel.totalPmData[i])
                                .toString(),
                          ),
                          // 昼の良品数
                          GraphBorderText(
                            text: tableModel.okAmData[i].toString(),
                          ),
                          // 夜の良品数
                          GraphBorderText(
                            text: tableModel.okPmData[i].toString(),
                          ),
                          // 昼と夜の良品合計数
                          GraphBorderText(
                            text: (tableModel.okAmData[i] +
                                    tableModel.okPmData[i])
                                .toString(),
                          ),
                          // 良品の累計数
                          GraphBorderText(
                            text: tableModel.cumulativeList[i].toString(),
                          ),
                          // 目標数
                          GraphBorderText(
                            text: targetModel.targetData[i].toString(),
                          ),
                          // 目標との差
                          GraphBorderText(
                            text: ((tableModel.okAmData[i] +
                                        tableModel.okPmData[i]) -
                                    targetModel.targetData[i])
                                .toString(),
                          ),
                          // 昼のNG
                          GraphBorderText(
                            text: tableModel.ngAmData[i].toString(),
                          ),
                          // 夜のNG
                          GraphBorderText(
                            text: tableModel.ngPmData[i].toString(),
                          ),
                          // NG合計
                          GraphBorderText(
                            text: (tableModel.ngAmData[i] +
                                    tableModel.ngPmData[i])
                                .toString(),
                          ),
                        ],
                      ),
                    }
                  ],
                ),
              ),
              Row(
                children: [
                  Text(
                    '''
                        入力日: ${targetModel.selectedDate.year}/${targetModel.selectedDate.month}/${targetModel.selectedDate.day}''',
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  ElevatedButton(
                    // Todo:async注意！忘れると動作順番入れ替わる！
                    onPressed: () async {
                      await targetModel.selectNowDate(context);
                      // handleModel.getMalData(
                      //     section: sectionData,
                      //     part: partData,
                      //     date:
                      //     '${mongoModel.selectedDate.year}年${mongoModel.selectedDate.month}月${mongoModel.selectedDate.day}日',
                      //     shift: mongoModel.shiftSelectedValue,
                      //     amPm: mongoModel.amOrPmSelectedValue);
                    },
                    child: const Text('日付選択'),
                  ),
                ],
              ),

              Row(
                children: [
                  const Text('目標台数送信'),
                  BaseTextField(
                      keybordType: TextInputType.number,
                      controller: targetController,
                      color: Colors.white,
                      borderColor: Colors.black45,
                      hintText: '目標台数を入力',
                      widthRate: 0.5),
                  BaseButton(
                      onPressed: () async {
                        await targetModel.sendData(
                            context: context,
                            section: sectionData,
                            part: partData,
                            date: targetModel.selectedDate,
                            // amPm: targetModel.amOrPmSelectedValue,
                            // shift: targetModel.shiftSelectedValue,
                            dateYear: targetModel.selectedDate.year,
                            dateMonth: targetModel.selectedDate.month,
                            dateDay: targetModel.selectedDate.day,
                            target: targetController.text);
                      },
                      widthRate: 0.3,
                      color: Colors.redAccent,
                      text: '送信'),
                ],
              ),
              BaseButton(
                  onPressed: () async {
                    await saveModel.output(
                        '''日付,${tableModel.monthList.toString().substring(1, tableModel.monthList.toString().length - 1)}
                総数昼,${tableModel.totalAmData.toString().substring(1, tableModel.totalAmData.toString().length - 1)}
                総数夜,${tableModel.totalPmData.toString().substring(1, tableModel.totalPmData.toString().length - 1)}
                総数合計,${tableModel.totalAmData.asMap().map((index, value) => MapEntry(index, value + tableModel.totalPmData[index])).values.toList().toString().substring(1, tableModel.totalAmData.asMap().map((index, value) => MapEntry(index, value + tableModel.totalPmData[index])).values.toList().toString().length - 1)}
                良品昼,${tableModel.okAmData.toString().substring(1, tableModel.okAmData.toString().length - 1)}
                良品夜,${tableModel.okPmData.toString().substring(1, tableModel.okPmData.toString().length - 1)}
                良品合計,${tableModel.okAmData.asMap().map((index, value) => MapEntry(index, value + tableModel.okPmData[index])).values.toList().toString().substring(1, tableModel.okAmData.asMap().map((index, value) => MapEntry(index, value + tableModel.okPmData[index])).values.toList().toString().length - 1)}
                累計,${tableModel.cumulativeList.toString().substring(1, tableModel.cumulativeList.toString().length - 1)}
                目標,${targetModel.targetData.toString().substring(1, targetModel.targetData.toString().length - 1)}
                NG数昼,${tableModel.ngAmData.toString().substring(1, tableModel.ngAmData.toString().length - 1)}
                NG数昼,${tableModel.ngPmData.toString().substring(1, tableModel.ngPmData.toString().length - 1)}
                NG数合計,${tableModel.ngAmData.asMap().map((index, value) => MapEntry(index, value + tableModel.ngPmData[index])).values.toList().toString().substring(1, tableModel.ngAmData.asMap().map((index, value) => MapEntry(index, value + tableModel.ngPmData[index])).values.toList().toString().length - 1)}
                ''');
                  },
                  widthRate: 0.4,
                  color: Colors.black45,
                  text: '保存')
            ],
          ),
        ),
      ),
    );
  }
}
