import 'package:aggregate/importer.dart';
import 'package:aggregate/models/cumulative_production_model.dart';
import 'package:mongo_dart/mongo_dart.dart';

import '../constant/string.dart';

final cumulativeProvider = StateNotifierProvider<CumulativeProductionNotifier,
    CumulativeProductionData>((ref) => CumulativeProductionNotifier());

class CumulativeProductionNotifier
    extends StateNotifier<CumulativeProductionData> {
  CumulativeProductionNotifier()
      : super(CumulativeProductionData(
          // 汚コード注意報
          firstController: TextEditingController(text: ''),
          secondController: TextEditingController(text: ''),
          thirdController: TextEditingController(text: ''),
          fourthController: TextEditingController(text: ''),
          firstOverController: TextEditingController(text: ''),
          secondOverController: TextEditingController(text: ''),
          thirdOverController: TextEditingController(text: ''),
          // 2列目
          firstController2: TextEditingController(text: ''),
          secondController2: TextEditingController(text: ''),
          thirdController2: TextEditingController(text: ''),
          fourthController2: TextEditingController(text: ''),
          firstOverController2: TextEditingController(text: ''),
          secondOverController2: TextEditingController(text: ''),
          thirdOverController2: TextEditingController(text: ''),
          // 3列目
          firstController3: TextEditingController(text: ''),
          secondController3: TextEditingController(text: ''),
          thirdController3: TextEditingController(text: ''),
          fourthController3: TextEditingController(text: ''),
          firstOverController3: TextEditingController(text: ''),
          secondOverController3: TextEditingController(text: ''),
          thirdOverController3: TextEditingController(text: ''),
          // 4列目
          firstController4: TextEditingController(text: ''),
          secondController4: TextEditingController(text: ''),
          thirdController4: TextEditingController(text: ''),
          fourthController4: TextEditingController(text: ''),
          firstOverController4: TextEditingController(text: ''),
          secondOverController4: TextEditingController(text: ''),
          thirdOverController4: TextEditingController(text: ''),
          // 5列目
          firstController5: TextEditingController(text: ''),
          secondController5: TextEditingController(text: ''),
          thirdController5: TextEditingController(text: ''),
          fourthController5: TextEditingController(text: ''),
          firstOverController5: TextEditingController(text: ''),
          secondOverController5: TextEditingController(text: ''),
          thirdOverController5: TextEditingController(text: ''),

          first: '',
          second: '',
          third: '',
          fourth: '',
          firstOver: '',
          secondOver: '',
          thirdOver: '',
          // 2列目
          first2: '',
          second2: '',
          third2: '',
          fourth2: '',
          firstOver2: '',
          secondOver2: '',
          thirdOver2: '',
          // 3列目
          first3: '',
          second3: '',
          third3: '',
          fourth3: '',
          firstOver3: '',
          secondOver3: '',
          thirdOver3: '',
          // 4列目
          first4: '',
          second4: '',
          third4: '',
          fourth4: '',
          firstOver4: '',
          secondOver4: '',
          thirdOver4: '',
          // 5列目
          first5: '',
          second5: '',
          third5: '',
          fourth5: '',
          firstOver5: '',
          secondOver5: '',
          thirdOver5: '',
        ));

  String host = Platform.environment['MONGO_DART_DRIVER_HOST'] ?? ipAddress;
  String port = Platform.environment['MONGO_DART_DRIVER_PORT'] ?? portNumber;

  Future<void> sendCumulativeData({
    required String section,
    required String part,
    required String date,
    required String shift,
    required String amPm,
    required BuildContext context,
    String? firstController,
    String? secondController,
    String? thirdController,
    String? fourthController,
    String? firstOverController,
    String? secondOverController,
    String? thirdOverController,
    // 2列目
    String? firstController2,
    String? secondController2,
    String? thirdController2,
    String? fourthController2,
    String? firstOverController2,
    String? secondOverController2,
    String? thirdOverController2,
    // 3列目
    String? firstController3,
    String? secondController3,
    String? thirdController3,
    String? fourthController3,
    String? firstOverController3,
    String? secondOverController3,
    String? thirdOverController3,
    // 4列目
    String? firstController4,
    String? secondController4,
    String? thirdController4,
    String? fourthController4,
    String? firstOverController4,
    String? secondOverController4,
    String? thirdOverController4,
    // 5列目
    String? firstController5,
    String? secondController5,
    String? thirdController5,
    String? fourthController5,
    String? firstOverController5,
    String? secondOverController5,
    String? thirdOverController5,
  }) async {
    try {
      final db = Db('mongodb://$host:$port/4ki');
      await db.open();
      // db削除
      // await db.drop();
      final collection = db.collection('cumulative_list');
      final filter = where
          .eq('section', section)
          .and(where.eq('part', part))
          .and(where.eq('date', date))
          .and(where.eq('shift', shift))
          .and(where.eq('amOrPm', amPm)); // 部署、部品、日付、シフト、昼夜をターゲットにする
      final update = ModifierBuilder()
          .set('firstController', firstController)
          .set('secondController', secondController)
          .set('thirdController', thirdController)
          .set('fourthController', fourthController)
          .set('firstOverController', firstOverController)
          .set('secondOverController', secondOverController)
          .set('thirdOverController', thirdOverController)
      // 2列目
          .set('firstController2', firstController2)
          .set('secondController2', secondController2)
          .set('thirdController2', thirdController2)
          .set('fourthController2', fourthController2)
          .set('firstOverController2', firstOverController2)
          .set('secondOverController2', secondOverController2)
          .set('thirdOverController2', thirdOverController2)
      // 3列目
          .set('firstController3', firstController3)
          .set('secondController3', secondController3)
          .set('thirdController3', thirdController3)
          .set('fourthController3', fourthController3)
          .set('firstOverController3', firstOverController3)
          .set('secondOverController3', secondOverController3)
          .set('thirdOverController3', thirdOverController3)
      // 4列目
          .set('firstController4', firstController4)
          .set('secondController4', secondController4)
          .set('thirdController4', thirdController4)
          .set('fourthController4', fourthController4)
          .set('firstOverController4', firstOverController4)
          .set('secondOverController4', secondOverController4)
          .set('thirdOverController4', thirdOverController4)
      // 5列目
          .set('firstController5', firstController5)
          .set('secondController5', secondController5)
          .set('thirdController5', thirdController5)
          .set('fourthController5', fourthController5)
          .set('firstOverController5', firstOverController5)
          .set('secondOverController5', secondOverController5)
          .set('thirdOverController5', thirdOverController5);
      await collection.updateOne(filter, update, upsert: true);
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('送信しました'),
        backgroundColor: Colors.green,
      ));
      db.close();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('送信に失敗しました'),
        backgroundColor: Colors.redAccent,
      ));
    }
  }

  Future<void> getCumulativeData({
    required BuildContext context,
    required String section,
    required String part,
    required String date,
    required String shift,
    required String amPm,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('cumulative_list');
    final filter = where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm));
    final result = await collection.findOne(filter);

    if (result != null) {
      state = state.copyWith(
        firstController: TextEditingController(text: result['firstController']),
        secondController: TextEditingController(text: result['secondController']),
        thirdController: TextEditingController(text: result['thirdController']),
        fourthController: TextEditingController(text: result['fourthController']),
        firstOverController: TextEditingController(text: result['firstOverController']),
        secondOverController: TextEditingController(text: result['secondOverController']),
        thirdOverController: TextEditingController(text: result['thirdOverController']),
        // 2列目
        firstController2: TextEditingController(text: result['firstController2']),
        secondController2: TextEditingController(text: result['secondController2']),
        thirdController2: TextEditingController(text: result['thirdController2']),
        fourthController2: TextEditingController(text: result['fourthController2']),
        firstOverController2: TextEditingController(text: result['firstOverController2']),
        secondOverController2: TextEditingController(text: result['secondOverController2']),
        thirdOverController2: TextEditingController(text: result['thirdOverController2']),
        // 3列目
        firstController3: TextEditingController(text: result['firstController3']),
        secondController3: TextEditingController(text: result['secondController3']),
        thirdController3: TextEditingController(text: result['thirdController3']),
        fourthController3: TextEditingController(text: result['fourthController3']),
        firstOverController3: TextEditingController(text: result['firstOverController3']),
        secondOverController3: TextEditingController(text: result['secondOverController3']),
        thirdOverController3: TextEditingController(text: result['thirdOverController3']),
        // 4列目
        firstController4: TextEditingController(text: result['firstController4']),
        secondController4: TextEditingController(text: result['secondController4']),
        thirdController4: TextEditingController(text: result['thirdController4']),
        fourthController4: TextEditingController(text: result['fourthController4']),
        firstOverController4: TextEditingController(text: result['firstOverController4']),
        secondOverController4: TextEditingController(text: result['secondOverController4']),
        thirdOverController4: TextEditingController(text: result['thirdOverController4']),
        // 5列目
        firstController5: TextEditingController(text: result['firstController5']),
        secondController5: TextEditingController(text: result['secondController5']),
        thirdController5: TextEditingController(text: result['thirdController5']),
        fourthController5: TextEditingController(text: result['fourthController5']),
        firstOverController5: TextEditingController(text: result['firstOverController5']),
        secondOverController5: TextEditingController(text: result['secondOverController5']),
        thirdOverController5: TextEditingController(text: result['thirdOverController5']),
      );
      await db.close();
    } else {
      // データが見つからなかった場合の処理
      // 初期値をセットするなどの処理を行います
      state = state.copyWith(
        firstController: TextEditingController(text: ''),
        secondController: TextEditingController(text: ''),
        thirdController: TextEditingController(text: ''),
        fourthController: TextEditingController(text: ''),
        firstOverController: TextEditingController(text: ''),
        secondOverController: TextEditingController(text: ''),
        thirdOverController: TextEditingController(text: ''),
        // 2列目
        firstController2: TextEditingController(text: ''),
        secondController2: TextEditingController(text: ''),
        thirdController2: TextEditingController(text: ''),
        fourthController2: TextEditingController(text: ''),
        firstOverController2: TextEditingController(text: ''),
        secondOverController2: TextEditingController(text: ''),
        thirdOverController2: TextEditingController(text: ''),
        // 3列目
        firstController3: TextEditingController(text: ''),
        secondController3: TextEditingController(text: ''),
        thirdController3: TextEditingController(text: ''),
        fourthController3: TextEditingController(text: ''),
        firstOverController3: TextEditingController(text: ''),
        secondOverController3: TextEditingController(text: ''),
        thirdOverController3: TextEditingController(text: ''),
        // 4列目
        firstController4: TextEditingController(text: ''),
        secondController4: TextEditingController(text: ''),
        thirdController4: TextEditingController(text: ''),
        fourthController4: TextEditingController(text: ''),
        firstOverController4: TextEditingController(text: ''),
        secondOverController4: TextEditingController(text: ''),
        thirdOverController4: TextEditingController(text: ''),
        // 5列目
        firstController5: TextEditingController(text: ''),
        secondController5: TextEditingController(text: ''),
        thirdController5: TextEditingController(text: ''),
        fourthController5: TextEditingController(text: ''),
        firstOverController5: TextEditingController(text: ''),
        secondOverController5: TextEditingController(text: ''),
        thirdOverController5: TextEditingController(text: ''),
      );
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('null'),
        backgroundColor: Colors.redAccent,
      ));
    }
  }
}
