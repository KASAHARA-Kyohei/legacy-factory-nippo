import 'package:aggregate/notifiers/dropdown_notifier.dart';
import 'package:aggregate/notifiers/part_notifier.dart';
import 'package:aggregate/view/dropdown_edit_page.dart';
import '../../importer.dart';

class PartListForDropdown extends ConsumerWidget {
  const PartListForDropdown(this.sectionData, {super.key});
  // 前の画面でタップして受け取った文字列を準備
  final String sectionData;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(partProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('部品一覧'),
      ),
      body: ListView.builder(
          itemCount: data.partList.toSet().toList().length,
          itemBuilder: (context, index) {
            return SingleChildScrollView(
              child: Padding(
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
                    title: Text(data.partList.toSet().toList()[index],
                        style: GoogleFonts.notoSans(
                            textStyle: const TextStyle(fontSize: 45))),
                    onTap: () async {
                      final dropNotifier = ref.read(dropdownProvider.notifier);
                      // 画面遷移前にデータを取得、更新
                      await dropNotifier.getMachineData(
                        section: sectionData,
                        part: data.partList.toSet().toList()[index],
                      );
                      await dropNotifier.setSelectedMachine('未選択');
                      await dropNotifier.setSelectedHandle('未選択');
                      // ignore: use_build_context_synchronously
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  // 前の画面から持ってきたsectionDataとタップした部品名を次の画面へ送る
                                  DropdownEditPage(
                                    sectionData,
                                    data.partList.toSet().toList()[index],
                                  )));
                    },
                  ),
                ),
              ),
            );
          }),
    );
  }
}
