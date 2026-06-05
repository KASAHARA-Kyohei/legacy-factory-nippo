import 'package:aggregate/importer.dart';
import 'package:aggregate/models/edit_model.dart';
import 'package:mongo_dart/mongo_dart.dart';

import '../component/base_icon_button.dart';
import '../constant/string.dart';

final editProvider = StateNotifierProvider<EditNotifier, EditData>((ref) => EditNotifier());

class EditNotifier extends StateNotifier<EditData> {
  EditNotifier()
      : super(EditData(
            startSelectedTime: DateTime.now(),
            endSelectedTime: DateTime.now(),
            itemSelectedValue: '対応内容を選択'));
  String host = Platform.environment['MONGO_DART_DRIVER_HOST'] ?? ipAddress;
  String port = Platform.environment['MONGO_DART_DRIVER_PORT'] ?? portNumber;

  Future<void> updateDetail({
    required BuildContext context,
    required ObjectId id,
    required String detail,
  }) async {
    try {
      final db = Db('mongodb://$host:$port/4ki');
      await db.open();
      final collection = db.collection('handle');
      await collection.updateOne(
        where.eq('_id', id),
        modify.set('detail', detail),
      );
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('送信が完了しました'),
          backgroundColor: Colors.green,
        ),
      );
      await db.close();
      state = state.copyWith();
    } catch (e) {
      debugPrint(e.toString());
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('送信エラーが発生'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }
  Future<void> updateTime ({required BuildContext context, required ObjectId id,required String time}) async {
    try {
      final db = Db('mongodb://$host:$port/4ki');
      await db.open();
      final collection = db.collection('handle');
      await collection.updateOne(where.eq('_id', id), modify.set('time', time));
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('送信が完了しました'),
        backgroundColor: Colors.green,
      ));
      await db.close();
    } catch (e) {
      debugPrint(e.toString());
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('送信エラーが発生'),
        backgroundColor: Colors.redAccent,
      ));
    }
  }
  Future<void> updateItem ({required BuildContext context, required ObjectId id,required String item}) async {
    try {
      final db = Db('mongodb://$host:$port/4ki');
      await db.open();
      // db削除
      // await db.drop();
      final collection = db.collection('handle');
      await collection.updateOne(where.eq('_id', id), modify.set('item', item));
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('送信が完了しました'),
        backgroundColor: Colors.green,
      ));
      await db.close();
    } catch (e) {
      debugPrint(e.toString());
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('送信エラーが発生'),
        backgroundColor: Colors.redAccent,
      ));
    }
  }
  Future<void> updateStartTime ({required BuildContext context, required ObjectId id,required String start}) async {
    try {
      final db = Db('mongodb://$host:$port/4ki');
      await db.open();
      // db削除
      // await db.drop();
      final collection = db.collection('handle');
      await collection.updateOne(where.eq('_id', id), modify.set('start', start));
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('送信が完了しました'),
        backgroundColor: Colors.green,
      ));
      await db.close();
    } catch (e) {
      debugPrint(e.toString());
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('送信エラーが発生'),
        backgroundColor: Colors.redAccent,
      ));
    }
  }
  Future<void> updateEndTime ({required BuildContext context, required ObjectId id,required String end}) async {
    try {
      final db = Db('mongodb://$host:$port/4ki');
      await db.open();
      // db削除
      // await db.drop();
      final collection = db.collection('handle');
      await collection.updateOne(where.eq('_id', id), modify.set('end', end));
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('送信が完了しました'),
        backgroundColor: Colors.green,
      ));
      await db.close();
    } catch (e) {
      debugPrint(e.toString());
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('送信エラーが発生'),
        backgroundColor: Colors.redAccent,
      ));
    }
  }

  Future<void> deleteData({
    required BuildContext context,
    required ObjectId id,
  }) async {
    try {
      final db = Db('mongodb://$host:$port/4ki');
      await db.open();
      final collection = db.collection('handle');
      // ignore: use_build_context_synchronously
      await showDialog<void>(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text('削除の確認'),
            content: const Text.rich(
              TextSpan(
                text: 'ボタンを押すと削除が実行されます。\n',
                style: TextStyle(fontWeight: FontWeight.normal),
                children: [
                  TextSpan(
                    text: '本当に削除しても良いですか？',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            actions: [
              BaseIconButton(
                  onPressed: () async {
                    await collection.remove(where.eq('_id', id));
                    db.close();
                    // ignore: use_build_context_synchronously
                    Navigator.pop(context); // ダイアログを閉じる
                    // ignore: use_build_context_synchronously
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('削除が完了しました'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                  heightRate: 0.02,
                  widthRate: 0.1,
                  color: Colors.redAccent,
                  text: '削除',
                  icon: const Icon(Icons.delete)),
              TextButton(
                child: const Text('キャンセル'),
                onPressed: () {
                  db.close();
                  Navigator.pop(context);
                },
              ),
            ],
          );
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('削除エラーが発生しました'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }


/*


 */

  void startTimeChange({required DateTime date}) {
    state = state.copyWith(startSelectedTime: date);
  }

  void endTimeChange({required DateTime date}) {
    state = state.copyWith(endSelectedTime: date);
  }

  void stateChange({required String value}) {
    state = state.copyWith(itemSelectedValue: value);
  }
}
