import 'dart:io';
import '../importer.dart';

// 以下はriverpodのモデル
final saveProvider = ChangeNotifierProvider((ref) => SaveModel());

class SaveModel extends ChangeNotifier {
  Future<void> output(String s) async {
    getFilePath().then((File file) {
      //thenの記述で非同期処理であるgetFilePath関数の処理を待っている
      file.writeAsString(s);
    });
  }

  Future<File> getFilePath() async {
    final directory = await getTemporaryDirectory();
    debugPrint(directory.path);
    return File('${directory.path}/test0101.csv');
  }
}
