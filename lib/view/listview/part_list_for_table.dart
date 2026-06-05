import 'package:aggregate/model/table_model.dart';
import 'package:aggregate/model/target_model.dart';
import 'package:aggregate/notifiers/part_notifier.dart';
import 'package:aggregate/view/chart_and_table.dart';
import '../../importer.dart';

class PartListForTable extends ConsumerWidget {
  const PartListForTable(this.sectionData, {super.key});
  // 前の画面でタップして受け取った文字列を準備
  final String sectionData;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final partData = ref.watch(partProvider);
    final TableModel tableModel = ref.watch(tableProvider);
    final TargetModel targetModel = ref.watch(targetProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('部品一覧'),
      ),
      body: ListView.builder(
          itemCount: partData.partList.toSet().toList().length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(top: 6, bottom: 6, left: 20, right: 20),
              child: Container(
                height: 76,
                decoration: BoxDecoration(
                  border: Border.all(
                      width: 1.4,
                      color: Colors.grey),
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                ),
                child: ListTile(
                  title: Text(partData.partList.toSet().toList()[index],
                      style: GoogleFonts.notoSans(
                          textStyle: const TextStyle(fontSize: 45))),
                  onTap: () async {
                    await tableModel.getYearMonth(
                        year: DateTime.now().year, month: DateTime.now().month);
                    await tableModel.getAmDataToList(
                      section: sectionData,
                      part: partData.partList.toSet().toList()[index],
                      amPm: '昼',
                      year: DateTime.now().year,
                      month: DateTime.now().month,
                      // day: 10
                    );
                    await tableModel.getPmDataToList(
                        section: sectionData,
                        part: partData.partList.toSet().toList()[index],
                        amPm: '夜',
                        year: DateTime.now().year,
                        month: DateTime.now().month);
                    await tableModel.cumulativeOkCount();
                    // 画面遷移前に目標台数を取得する処理
                    await targetModel.getYearMonth(
                        year: DateTime.now().year, month: DateTime.now().month);
                    await targetModel.getTargetDataToList(
                        section: sectionData,
                        part: partData.partList.toSet().toList()[index],
                        year: DateTime.now().year,
                        month: DateTime.now().month);
                    // ignore: use_build_context_synchronously
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                // 前の画面から持ってきたsectionDataとタップした部品名を次の画面へ送る
                                ChartAndTable(
                                    partData.partList.toSet().toList()[index],
                                    sectionData)));
                  },
                ),
              ),
            );
          }),
    );
  }
}
