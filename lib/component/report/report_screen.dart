import 'package:aggregate/importer.dart';
import 'package:aggregate/notifiers/handle_notifier.dart';
import '../../view/edit_page.dart';

class ReportScreen extends ConsumerWidget {
  const ReportScreen(this.partData, this.sectionData, {Key? key})
      : super(key: key);
  final String partData;
  final String sectionData;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final handleData = ref.watch(handleProvider);
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: Colors.black45),
          borderRadius: BorderRadius.circular(10)),
      width: MediaQuery.of(context).size.width * 0.4,
      height: MediaQuery.of(context).size.height * 0.67,
      alignment: Alignment.center,
      child: ListView.builder(
          // Todo:DBから取得処理追加、行間もう少し狭く、ビュー下に入力画面
          itemCount: handleData.handleData.length,
          itemBuilder: (context, index) {
            final startTime = handleData.handleData[index]['start']
                .toString()
                .substring(11, 16); // 対応開始時間
            final endTime = handleData.handleData[index]['end']
                .toString()
                .substring(11, 16); // 対応終了時間
            final handleTime =
                double.parse(handleData.handleData[index]['time'])
                    .toStringAsFixed(2); // 対応時間
            final cellAndModel = handleData.handleData[index]['cellAndModel']; // セルと型式
            final machine = handleData.handleData[index]['machineData']; // 設備
            final item = handleData.handleData[index]['item']; // 対応項目
            final detail = handleData.handleData[index]['detail']; // 対応内容
            final handle = handleData.handleData[index]['handleData']; // ドロップダウンからの選択対応内容
            return Container(
              decoration: BoxDecoration(
                  color: handleTime == '0.00' ? Colors.redAccent : null, // 背景色の設定
                  border: const Border(bottom: BorderSide(color: Colors.black45))),
              child: ListTile(
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => EditPage(
                                  sectionData,
                                  partData,
                                  handleData.handleData[index]['_id'],
                                  handleData.handleData[index]['detail'],
                                  handleData.handleData[index]['start'],
                                  handleData.handleData[index]['end'],
                                  handleData.handleData[index]['time'],
                                  handleData.handleData[index]['item'],
                                  handleData.handleData[index]['handleData'],
                                )));
                  },
                ),
                title: Text(
                  // ignore: prefer_interpolation_to_compose_strings
                  '${handleTime == '0.00' ? '対応中 ： ' + startTime + ' 〜' + '\nセル型式：' + cellAndModel + '   設備：' + machine
                                        : startTime + ' 〜 ' + endTime + '  対応時間：' + handleTime + '分' +
                      '\nセル型式：' + cellAndModel + '   設備：' + machine}'
                      '\n項目：' + item,
                  style: const TextStyle(fontSize: 14, color: Colors.black87),
                ),
                subtitle: detail.isEmpty
                    ? Text(
                        handle,
                        style:
                            const TextStyle(fontSize: 18, color: Colors.black),
                      )
                    : Text(
                        detail,
                        style:
                            const TextStyle(fontSize: 18, color: Colors.black),
                      ),
              ),
            );
          }),
    );
  }
}
