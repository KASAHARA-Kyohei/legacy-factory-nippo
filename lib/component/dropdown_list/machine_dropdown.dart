import '../../importer.dart';
import '../../models/dropdown_model.dart';
import '../../notifiers/dropdown_notifier.dart';

class MachineDropdown extends ConsumerWidget {
  const MachineDropdown({
    Key? key,
    required this.dropdownData,
    required this.sectionData,
    required this.partList,
  }) : super(key: key);

  final DropdownData dropdownData;
  final String sectionData;
  final String partList;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 重複値を除去する処理
    List<String> uniqueMachineList = dropdownData.machineList.toSet().toList();

    // 空の文字列を除外する
    uniqueMachineList =
        uniqueMachineList.where((String value) => value.isNotEmpty).toList();

    return DropdownButton<String>(
      value: dropdownData.selectedMachine,
      icon: const Icon(Icons.arrow_downward),
      elevation: 16,
      style: const TextStyle(color: Colors.black87),
      underline: Container(
        height: 2,
        color: Colors.deepPurpleAccent,
      ),
      onChanged: (String? value) async {
        if (value != null) {
          final dropNotifier = ref.read(dropdownProvider.notifier);
          await dropNotifier.getMachineData(
              section: sectionData, part: partList);

          await dropNotifier.setSelectedMachine(value);
        }
      },
      items: [
        DropdownMenuItem<String>(
          value: '未選択',
          child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.1,
              child: const Text('設備名を選択')),
        ),
        // 重複値を除去した uniqueMachineList を使用して DropdownMenuItem を生成
        ...uniqueMachineList.map((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.1,
                child: Text(
                  value,
                  overflow: TextOverflow.ellipsis,
                )),
          );
        }).toList(),
      ],
    );
  }
}
