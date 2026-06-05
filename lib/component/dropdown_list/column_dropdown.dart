import '../../importer.dart';
import '../../models/part_moel.dart';
import '../../notifiers/part_notifier.dart';
import '../base_text.dart';

class ColumnDropdownData extends ConsumerWidget {
  const ColumnDropdownData({
    super.key,
  });
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final partDataProvider = ref.watch(partProvider);
    return DropdownButton(
      icon: const Icon(Icons.arrow_downward),
      elevation: 16,
      style: const TextStyle(color: Colors.black87),
      underline: Container(
        height: 2,
        color: Colors.redAccent,
      ),
      value: partDataProvider.processSelectedValue,
      items: [
        DropdownMenuItem(
            value: '未選択',
            child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.12,
                child: const BaseText(text: 'セルと型式を選択', size: 12,))),
        DropdownMenuItem(
          value: partDataProvider.firstColumn,
          child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.12,
              child: Text(
                partDataProvider.firstColumn,
                style: const TextStyle(fontSize: 12),
                overflow: TextOverflow.ellipsis,
              )),
        ),
        if (partDataProvider.secondColumn.isNotEmpty)
          DropdownMenuItem(
            value: partDataProvider.secondColumn,
            child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.12,
                child: Text(
                  partDataProvider.secondColumn,
                  style: const TextStyle(fontSize: 12),
                  overflow: TextOverflow.ellipsis,
                )),
          ),
        if (partDataProvider.thirdColumn.isNotEmpty)
          DropdownMenuItem(
            value: partDataProvider.thirdColumn,
            child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.12,
                child: Text(
                  partDataProvider.thirdColumn,
                  style: const TextStyle(fontSize: 12),
                  overflow: TextOverflow.ellipsis,
                )),
          ),
        if (partDataProvider.fourthColumn.isNotEmpty)
          DropdownMenuItem(
            value: partDataProvider.fourthColumn,
            child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.12,
                child: Text(
                  partDataProvider.fourthColumn,
                  style: const TextStyle(fontSize: 12),
                  overflow: TextOverflow.ellipsis,
                )),
          ),
        if (partDataProvider.fifthColumn.isNotEmpty)
          DropdownMenuItem(
            value: partDataProvider.fifthColumn,
            child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.12,
                child: Text(
                  partDataProvider.fifthColumn,
                  style: const TextStyle(fontSize: 12),
                  overflow: TextOverflow.ellipsis,
                )),
          ),
      ],
      onChanged: (String? value) {
        final partNotifier = ref.read(partProvider.notifier);
        partNotifier.processChange(value: value!);
      },
    );
  }
}
