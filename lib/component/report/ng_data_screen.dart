import 'package:aggregate/importer.dart';
import 'package:aggregate/notifiers/ng_data_notifier.dart';

class NgDataScreen extends ConsumerWidget {
  const NgDataScreen(this.partData, this.sectionData, {Key? key})
      : super(key: key);
  final String partData;
  final String sectionData;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ngData = ref.watch(ngProvider);
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: Colors.black45),
          borderRadius: const BorderRadius.vertical(bottom: Radius.circular(10))),
      width: MediaQuery.of(context).size.width * 0.91,
      height: MediaQuery.of(context).size.height * 0.1,
      alignment: Alignment.center,
      child: ListView.builder(
        // Todo:DBから取得処理追加、行間もう少し狭く、ビュー下に入力画面
          itemCount: ngData.ngData.length,
          itemBuilder: (context, index) {
            final detail = ngData.ngData[index]['detail']; // 詳細
            final cellAndModel = ngData.ngData[index]['cellAndModel']; // セルと型式
            final discoveryProcess = ngData.ngData[index]['discoveryProcess']; // 発見工程
            final process = ngData.ngData[index]['process']; // 工程外or工程内
            final ngCount = ngData.ngData[index]['ngCount']; // 不良数
            final remarks = ngData.ngData[index]['remarks']; // 備考
            final id = ngData.ngData[index]['_id']; // 備考
            return Container(
              decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: Colors.black45))),
              child: ListTile(
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () async {
                    final ngNotifier = ref.read(ngProvider.notifier);
                    await ngNotifier.deleteData(context: context, id: id);
                  },
                ),
                title: Text(
                  // handlemodel.getしたデータを並べる
                  // ignore: prefer_interpolation_to_compose_strings
                  '内容 ： ' + detail + '　　　セルと型式　：　' + cellAndModel + '　　　発見工程  :  ' + discoveryProcess + '　　　内・外・TP ： ' + process
                  + '　　　不良数 : ' + ngCount + '　　　備考 : ' + remarks,
                  style: const TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ),
            );
          }),
    );
  }
}
