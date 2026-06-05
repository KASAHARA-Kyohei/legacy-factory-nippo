import 'package:aggregate/notifiers/part_notifier.dart';
import '../../importer.dart';
import 'part_list_for_table.dart';

class SectionListForTable extends ConsumerWidget {
  const SectionListForTable({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dataPart = ref.watch(partProvider);
    final partNotifier = ref.read(partProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        title: const Text('ショップ一覧'),
      ),
      body: ListView.builder(
          itemCount: dataPart.sectionList.toSet().toList().length,
          itemBuilder: (context, index) {
            return Padding(
              padding:
                  const EdgeInsets.only(top: 6, bottom: 6, left: 20, right: 20),
              child: Container(
                height: 76,
                decoration: BoxDecoration(
                    border: Border.all(width: 1.4, color: Colors.grey),
                    borderRadius: const BorderRadius.all(Radius.circular(10))),
                child: ListTile(
                    title: Text(dataPart.sectionList.toSet().toList()[index],
                        style: GoogleFonts.notoSans(
                            textStyle: const TextStyle(fontSize: 45))),
                    onTap: () {
                      partNotifier.getPartData(
                          section:
                              dataPart.sectionList.toSet().toList()[index]);
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              // タップした部署名を送る
                              builder: (context) => PartListForTable(dataPart
                                  .sectionList
                                  .toSet()
                                  .toList()[index])));
                    }),
              ),
            );
          }),
    );
  }
}
