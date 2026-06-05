import 'package:aggregate/importer.dart';
import 'package:aggregate/model/time_model.dart';

class TimeDialog extends ConsumerWidget {
  const TimeDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final TimeModel timeModel = ref.watch(timeProvider.notifier);
    return AlertDialog(
      title: const Text('対応中です。'),
      content: const Text('対応終了ボタンを押すと自動的に時間が反映されます。'),
      actions: [
        ElevatedButton(
          onPressed: () async {
            timeModel.endCount();
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
          child: const Text('対応終了'),
        ),
        const SizedBox(
          width: 30,
        ),
        GestureDetector(
          child: const Text('戻る'),
          onTap: () {
            Navigator.pop(context);
          },
        ),
        const SizedBox(
          width: 15,
        )
      ],
    );
  }
}
