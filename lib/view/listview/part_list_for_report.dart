import 'package:aggregate/notifiers/cumulative_production_notifier.dart';
import 'package:aggregate/notifiers/dropdown_notifier.dart';
import 'package:aggregate/notifiers/handle_notifier.dart';
import 'package:aggregate/notifiers/ng_data_notifier.dart';
import 'package:aggregate/notifiers/part_notifier.dart';
import 'package:aggregate/notifiers/report_notifier.dart';
import 'package:aggregate/view/report_screen.dart';
import '../../importer.dart';

class PartListForReport extends ConsumerWidget {
  const PartListForReport(this.sectionData, {super.key});
  // 前の画面でタップして受け取った文字列を準備
  final String sectionData;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(partProvider);
    final reportData = ref.watch(reportProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('部品一覧'),
      ),
      body: ListView.builder(
          itemCount: data.partList.toSet().toList().length,
          itemBuilder: (context, index) {
            return Padding(
              padding:
                  const EdgeInsets.only(top: 6, bottom: 6, left: 20, right: 20),
              child: Container(
                height: 76,
                decoration: BoxDecoration(
                  border: Border.all(
                      width: 1.4,
                      color: Colors.black54),
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                ),
                child: ListTile(
                  title: Text(data.partList.toSet().toList()[index],
                      style: GoogleFonts.notoSans(
                          textStyle: const TextStyle(fontSize: 45))),
                  onTap: () async {
                    final part = data.partList.toSet().toList()[index];
                    final handleNotifier = ref.read(handleProvider.notifier);
                    final dropNotifier = ref.read(dropdownProvider.notifier);
                    final partNotifier = ref.read(partProvider.notifier);
                    final ngNotifier = ref.read(ngProvider.notifier);
                    final cumulativeNotifier = ref.read(cumulativeProvider.notifier);
                    final reportNotifier = ref.read(reportProvider.notifier);

                    // 画面遷移前にDBからデータ取得してみる
                    await handleNotifier.getMalData(
                        section: sectionData,
                        part: part,
                        date: DateTime.now().toString(),
                        amPm: '昼',
                        shift: 'A');
                    await dropNotifier.getMachineData(
                      section: sectionData,
                      part: part,
                    );
                    await dropNotifier.getHandleData(
                      section: sectionData,
                      part: part, value: reportData.itemSelectedValue,
                    );
                    await handleNotifier.getMalData(
                        section: sectionData,
                        part: part,
                        date:
                            '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
                        shift: reportData.shiftSelectedValue,
                        amPm: reportData.amOrPmSelectedValue);
                    await partNotifier.getColumnData(
                        section: sectionData,
                        part: part);
                    await dropNotifier.setSelectedMachine('未選択');
                    await dropNotifier.setSelectedHandle('未選択');
                    await partNotifier.processChange(value: '未選択');
                    await ngNotifier.ngProcessChange(value: '未選択');
                    // ignore: use_build_context_synchronously
                    await cumulativeNotifier.getCumulativeData(
                        section: sectionData,
                        part: part,
                        date:
                        '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
                        shift: reportData.shiftSelectedValue,
                        amPm: reportData.amOrPmSelectedValue,
                        context: context);
                    await reportNotifier.getHumanData(section: sectionData,
                      part: part,
                      date:
                      '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
                      shift: reportData.shiftSelectedValue,
                      amPm: reportData.amOrPmSelectedValue,);
                    // ignore: use_build_context_synchronously
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                // 前の画面から持ってきたsectionDataとタップした部品名を次の画面へ送る
                                ReportScreen(
                                  sectionData,
                                  part,
                                  data.ctData[index],
                                  data.utilizationData[index],
                                )));
                  },
                ),
              ),
            );
          }),
    );
  }
}
