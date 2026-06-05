import 'package:aggregate/importer.dart';
import 'package:mongo_dart/mongo_dart.dart';

import '../component/base_icon_button.dart';
import '../constant/string.dart';
import '../models/dropdown_model.dart';

final dropdownProvider = StateNotifierProvider<DropdownNotifier, DropdownData>(
    (ref) => DropdownNotifier());

class DropdownNotifier extends StateNotifier<DropdownData> {
  DropdownNotifier()
      : super(const DropdownData(
            handleList: [],
            machineList: [],
            selectedMachine: '未選択',
            selectedHandle: '未選択'));
  String host = Platform.environment['MONGO_DART_DRIVER_HOST'] ?? ipAddress;
  String port = Platform.environment['MONGO_DART_DRIVER_PORT'] ?? portNumber;

  Future<void> sendHandleData(
      {required BuildContext context,
      required String section,
      required String part,
        required String value,
      required String handleData,
      }) async {
    try {
      final db = Db('mongodb://$host:$port/4ki');
      await db.open();
      // db削除
      // await db.drop();
      final collection = db.collection('dropdown_list');
      await collection.insertMany([
        {
          /*
          section => 部署名　part => 部品名　date => 日付
           */
          'section': section,
          'part': part,
          'slectedValue': value,
          'handleList': handleData,
        },
      ]);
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

  Future<void> sendMachineData(
      {required BuildContext context,
        required String section,
        required String part,
        required String machineData}) async {
    try {
      final db = Db('mongodb://$host:$port/4ki');
      await db.open();
      // db削除
      // await db.drop();
      final collection = db.collection('dropdown_list');
      await collection.insertMany([
        {
          /*
          section => 部署名　part => 部品名　date => 日付
           */
          'section': section,
          'part': part,
          'machineList': machineData,
        },
      ]);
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

  Future<void> getMachineData(
      {required String section, required String part}) async {
    final machineList = <String>[];

    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('dropdown_list');
    final results = await collection
        .find(where.eq('section', section).and(where.eq('part', part)))
        .toList();

    results.forEach((res) {
      final result2 = res['machineList'] as String?;
      if (result2 != null) {
        machineList.add(result2);
      }
    });

    state = state.copyWith(machineList: machineList);

    await db.close();
  }

  Future<void> getHandleData(
      {required String section, required String part, required String value}) async {
    final newList = <String>[];

    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('dropdown_list');
    final results = await collection
        .find(where.eq('section', section).and(where.eq('part', part)).and(where.eq('slectedValue', value)))
        .toList();

    results.forEach((res) {
      final result = res['handleList'] as String;

      if (result != null) {
        newList.add(result);
      }
    });

    state = state.copyWith(handleList: newList);

    await db.close();
  }

  Future<void> deleteHandleData({
    required String section,
    required String part,
    required BuildContext context,
    required String handle,
  }) async {
    try {
      final db = Db('mongodb://$host:$port/4ki');
      await db.open();
      final collection = db.collection('dropdown_list');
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
                    await collection.deleteOne(where.eq('handleList', handle));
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

  Future<void> deleteMachineData({
    required String section,
    required String part,
    required BuildContext context,
    required String machine,
  }) async {
    try {
      final db = Db('mongodb://$host:$port/4ki');
      await db.open();
      final collection = db.collection('dropdown_list');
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
                    await collection.deleteOne(where.eq('machineList', machine));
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

  Future<void> setSelectedMachine(String machine) async {
    state = state.copyWith(selectedMachine: machine);
  }

  Future<void> setSelectedHandle(String handle) async {
    state = state.copyWith(selectedHandle: handle);
  }
}
