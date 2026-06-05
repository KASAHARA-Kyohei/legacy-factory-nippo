import 'package:aggregate/importer.dart';
import 'package:aggregate/models/part_moel.dart';
import 'package:mongo_dart/mongo_dart.dart';

import '../constant/string.dart';

final partProvider =
    StateNotifierProvider<PartNotifier, PartData>((ref) => PartNotifier());

class PartNotifier extends StateNotifier<PartData> {
  PartNotifier()
      : super(const PartData(
          partList: [],
          firstColumn: '',
          secondColumn: '',
          thirdColumn: '',
          fourthColumn: '',
          fifthColumn: '',
          ctData: [],
          utilizationData: [],
          sectionList: [],
          processSelectedValue: '未選択',
        ));

  String host = Platform.environment['MONGO_DART_DRIVER_HOST'] ?? ipAddress;
  String port = Platform.environment['MONGO_DART_DRIVER_PORT'] ?? portNumber;

  Future<void> sendData(
      {required BuildContext context,
      required String section,
      required String part,
      required String firstColumn,
      required String secondColumn,
      required String thirdColumn,
      required String fourthColumn,
      required String fifthColumn,
      required String ct,
      required String utilization}) async {
    try {
      final db = Db('mongodb://$host:$port/4ki');
      await db.open();
      final collection = db.collection('admin_only');
      final filter = where.eq('section', section);
      final update = ModifierBuilder()
          .set('part', part)
          .set('firstColumn', firstColumn)
          .set('secondColumn', secondColumn)
          .set('thirdColumn', thirdColumn)
          .set('fourthColumn', fourthColumn)
          .set('fifthColumn', fifthColumn)
          .set('ct', ct)
          .set('utilization', utilization);
      await collection.updateOne(filter, update, upsert: true);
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

  Future<void> getSectionData() async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('admin_only');

    final newSectionList = <String>[];
    await collection.find().forEach((res) {
      final sectionRes = res['section'] as String;
      newSectionList.add(sectionRes);
    });

    state = state.copyWith(sectionList: newSectionList);

    await db.close();
  }

  Future<void> getPartData({required String section}) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('admin_only');
    final partList = <String>[];
    final ctData = <String>[];
    final utilizationData = <String>[];

    await collection.find(where.eq('section', section)).forEach((res) {
      final result = res['part'] as String;
      final result2 = res['ct'] as String;
      final result3 = res['utilization'] as String;
      partList.add(result);
      ctData.add(result2);
      utilizationData.add(result3);
    });

    state = state.copyWith(
      partList: partList,
      ctData: ctData,
      utilizationData: utilizationData,
    );

    await db.close();
  }

  Future<void> getPartCtUtilizationData({
    required String section,
    required String part,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');

    await db.open();
    final collection = db.collection('admin_only');

    final ctData = <String>[];
    final utilizationData = <String>[];

    await collection
        .find(where.eq('section', section).and(where.eq('part', part)))
        .forEach((res) {
      final result2 = res['ct'] as String;
      final result3 = res['utilization'] as String;
      ctData.add(result2);
      utilizationData.add(result3);
    });

    await db.close();

    state = state.copyWith(
      ctData: ctData,
      utilizationData: utilizationData,
    );
  }

  Future<void> getColumnData(
      {required String section, required String part}) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('admin_only');

    try {
      final queryResult = await collection
          .find(where.eq('section', section).and(where.eq('part', part)))
          .first;

      if (queryResult != null) {
        final updatedData = state.copyWith(
          firstColumn: queryResult['firstColumn'] as String,
          secondColumn: queryResult['secondColumn'] as String,
          thirdColumn: queryResult['thirdColumn'] as String,
          fourthColumn: queryResult['fourthColumn'] as String,
          fifthColumn: queryResult['fifthColumn'] as String,
        );

        state = updatedData;
      }
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      await db.close();
    }
  }

  Future<void> processChange({required String value}) async {
    state = state.copyWith(processSelectedValue: value);
  }
}
