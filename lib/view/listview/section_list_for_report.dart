import 'package:aggregate/notifiers/part_notifier.dart';
import '../../importer.dart';
import 'part_list_for_report.dart';

class SectionListForReport extends ConsumerWidget {
  const SectionListForReport({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(partProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('ショップ一覧'),
      ),
      body: ListView.builder(
        itemCount: data.sectionList.toSet().toList().length,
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
                title: Text(data.sectionList.toSet().toList()[index],
                    style: GoogleFonts.notoSans(
                        textStyle: const TextStyle(fontSize: 45))),
                onTap: () async {
                  final partNotifier = ref.read(partProvider.notifier);
                  await partNotifier.getPartData(
                      section: data.sectionList.toSet().toList()[index]);
                  // ignore: use_build_context_synchronously
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PartListForReport(
                          data.sectionList.toSet().toList()[index]),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
