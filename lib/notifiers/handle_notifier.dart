import 'package:aggregate/importer.dart';
import 'package:aggregate/models/handle_moel.dart';
import 'package:mongo_dart/mongo_dart.dart';

import '../constant/string.dart';

final handleProvider = StateNotifierProvider<HandleNotifier, HandleData>(
    (ref) => HandleNotifier());

class HandleNotifier extends StateNotifier<HandleData> {
  HandleNotifier()
      : super(const HandleData(
          handleData: [],
          notOperatedStoppageFirstColumnData: [],
          notOperatedStoppageSecondColumnData: [],
          notOperatedStoppageThirdColumnData: [],
          notOperatedStoppageFourthColumnData: [],
          notOperatedStoppageFifthColumnData: [],
          plannedOutageFirstColumnData: [],
          plannedOutageSecondColumnData: [],
          plannedOutageThirdColumnData: [],
          plannedOutageFourthColumnData: [],
          plannedOutageFifthColumnData: [],
          frequentStoppageFirstColumnData: [],
          frequentStoppageSecondColumnData: [],
          frequentStoppageThirdColumnData: [],
          frequentStoppageFourthColumnData: [],
          frequentStoppageFifthColumnData: [],
          toolChangeStoppageFirstColumnData: [],
          toolChangeStoppageSecondColumnData: [],
          toolChangeStoppageThirdColumnData: [],
          toolChangeStoppageFourthColumnData: [],
          toolChangeStoppageFifthColumnData: [],
          qualityResponseTimeFirstColumnData: [],
          qualityResponseTimeSecondColumnData: [],
          qualityResponseTimeThirdColumnData: [],
          qualityResponseTimeFourthColumnData: [],
          qualityResponseTimeFifthColumnData: [],
          pmTimeFirstColumnData: [],
          pmTimeSecondColumnData: [],
          pmTimeThirdColumnData: [],
          pmTimeFourthColumnData: [],
          pmTimeFifthColumnData: [],
          maintenanceRepairStoppageFirstColumnData: [],
          maintenanceRepairStoppageSecondColumnData: [],
          maintenanceRepairStoppageThirdColumnData: [],
          maintenanceRepairStoppageFourthColumnData: [],
          maintenanceRepairStoppageFifthColumnData: [],
          waitStoppageFirstColumnData: [],
          waitStoppageSecondColumnData: [],
          waitStoppageThirdColumnData: [],
          waitStoppageFourthColumnData: [],
          waitStoppageFifthColumnData: [], notCheckEnd: false,
        ));

  String host = Platform.environment['MONGO_DART_DRIVER_HOST'] ?? ipAddress;
  String port = Platform.environment['MONGO_DART_DRIVER_PORT'] ?? portNumber;

  Future<void> sendHandleData({
    required BuildContext context,
    required String sectionData,
    required String partData,
    required String date,
    required String amPm,
    required String shift,
    required String start,
    required String end,
    required String item,
    required String detail,
    required String time,
    required String machineData,
    required String handleData,
    required String cellAndModel,
  }) async {
    try {
      final db = Db('mongodb://$host:$port/4ki');

      await db.open();
      // db削除
      // await db.drop();
      final collection = db.collection('handle');
      // ここはupsertだめ　どんどん追加していく
      await collection.insertMany([
        {
          'section': sectionData,
          'part': partData,
          'date': date,
          'amOrPm': amPm,
          'shift': shift,
          'time': time,
          'start': start,
          'end': end,
          'item': item,
          'detail': detail,
          'machineData': machineData,
          'handleData': handleData,
          'cellAndModel': cellAndModel,
        },
      ]);

      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('送信が完了しました'),
        backgroundColor: Colors.green,
      ));
      await db.close();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('送信エラーが発生'),
        backgroundColor: Colors.redAccent,
      ));
    }
  }

  Future<void> getMalData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');

    final newData = <Map>[];
    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm)))
        .forEach((res) {
      newData.add(res);
    });

    state = state.copyWith(handleData: newData);

    await db.close();
  }




  Future<void> getNotOperatedStoppageFirstColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    final mergedIntervals = <DateTime, int>{};

    await collection.find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel))).forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      final differenceInSeconds = end.difference(start).inSeconds;

      var merged = false;
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart.add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] = newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      if (!merged) {
        mergedIntervals[start] = differenceInSeconds;
      }
    });

    state = state.copyWith(notOperatedStoppageFirstColumnData: mergedIntervals.values.toList());

    await db.close();
  }

  Future<void> getNotOperatedStoppageSecondColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    final mergedIntervals = <DateTime, int>{};

    await collection.find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel))).forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      final differenceInSeconds = end.difference(start).inSeconds;

      var merged = false;
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart.add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] = newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      if (!merged) {
        mergedIntervals[start] = differenceInSeconds;
      }
    });

    state = state.copyWith(notOperatedStoppageSecondColumnData: mergedIntervals.values.toList());

    await db.close();
  }


  Future<void> getNotOperatedStoppageThirdColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    final mergedIntervals = <DateTime, int>{};

    await collection.find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel))).forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      final differenceInSeconds = end.difference(start).inSeconds;

      var merged = false;
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart.add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] = newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      if (!merged) {
        mergedIntervals[start] = differenceInSeconds;
      }
    });

    state = state.copyWith(notOperatedStoppageThirdColumnData: mergedIntervals.values.toList());

    await db.close();
  }


  Future<void> getNotOperatedStoppageFourthColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    final mergedIntervals = <DateTime, int>{};

    await collection.find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel))).forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      final differenceInSeconds = end.difference(start).inSeconds;

      var merged = false;
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart.add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] = newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      if (!merged) {
        mergedIntervals[start] = differenceInSeconds;
      }
    });

    state = state.copyWith(notOperatedStoppageFourthColumnData: mergedIntervals.values.toList());

    await db.close();
  }


  Future<void> getNotOperatedStoppageFifthColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    final mergedIntervals = <DateTime, int>{};

    await collection.find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel))).forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      final differenceInSeconds = end.difference(start).inSeconds;

      var merged = false;
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart.add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] = newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      if (!merged) {
        mergedIntervals[start] = differenceInSeconds;
      }
    });

    state = state.copyWith(notOperatedStoppageFifthColumnData: mergedIntervals.values.toList());

    await db.close();
  }


  Future<void> getPlannedOutageFirstColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    final mergedIntervals = <DateTime, int>{};

    await collection.find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel))).forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      final differenceInSeconds = end.difference(start).inSeconds;

      var merged = false;
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart.add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] = newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      if (!merged) {
        mergedIntervals[start] = differenceInSeconds;
      }
    });

    state = state.copyWith(plannedOutageFirstColumnData: mergedIntervals.values.toList());

    await db.close();
  }


  Future<void> getPlannedOutageSecondColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    final mergedIntervals = <DateTime, int>{};

    await collection.find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel))).forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      final differenceInSeconds = end.difference(start).inSeconds;

      var merged = false;
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart.add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] = newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      if (!merged) {
        mergedIntervals[start] = differenceInSeconds;
      }
    });

    state = state.copyWith(plannedOutageSecondColumnData: mergedIntervals.values.toList());

    await db.close();
  }

  Future<void> getPlannedOutageThirdColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    final mergedIntervals = <DateTime, int>{};

    await collection.find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel))).forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      final differenceInSeconds = end.difference(start).inSeconds;

      var merged = false;
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart.add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] = newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      if (!merged) {
        mergedIntervals[start] = differenceInSeconds;
      }
    });

    state = state.copyWith(plannedOutageThirdColumnData: mergedIntervals.values.toList());

    await db.close();
  }


  Future<void> getPlannedOutageFourthColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    final mergedIntervals = <DateTime, int>{};

    await collection.find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel))).forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      final differenceInSeconds = end.difference(start).inSeconds;

      var merged = false;
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart.add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] = newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      if (!merged) {
        mergedIntervals[start] = differenceInSeconds;
      }
    });

    state = state.copyWith(plannedOutageFourthColumnData: mergedIntervals.values.toList());

    await db.close();
  }


  Future<void> getPlannedOutageFifthColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    final mergedIntervals = <DateTime, int>{};

    await collection.find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel))).forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      final differenceInSeconds = end.difference(start).inSeconds;

      var merged = false;
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart.add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] = newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      if (!merged) {
        mergedIntervals[start] = differenceInSeconds;
      }
    });

    state = state.copyWith(plannedOutageFifthColumnData: mergedIntervals.values.toList());

    await db.close();
  }


  Future<void> getFrequentStoppageFirstColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');

    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      final differenceInMinutes = end.difference(start).inSeconds;

      var merged = false;
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart.add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] = newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }

      if (!merged) {
        mergedIntervals[start] = differenceInMinutes;
      }
    });

    db.close();

    state = state.copyWith(frequentStoppageFirstColumnData: mergedIntervals.values.toList());
  }


  Future<void> getFrequentStoppageSecondColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');

    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      final differenceInMinutes = end.difference(start).inSeconds;

      var merged = false;
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart.add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] = newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }

      if (!merged) {
        mergedIntervals[start] = differenceInMinutes;
      }
    });

    db.close();

    state = state.copyWith(frequentStoppageSecondColumnData: mergedIntervals.values.toList());
  }

  Future<void> getFrequentStoppageThirdColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');

    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      final differenceInMinutes = end.difference(start).inSeconds;

      var merged = false;
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart.add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] = newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }

      if (!merged) {
        mergedIntervals[start] = differenceInMinutes;
      }
    });

    db.close();

    state = state.copyWith(frequentStoppageThirdColumnData: mergedIntervals.values.toList());
  }


  Future<void> getFrequentStoppageFourthColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');

    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      final differenceInMinutes = end.difference(start).inSeconds;

      var merged = false;
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart.add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] = newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }

      if (!merged) {
        mergedIntervals[start] = differenceInMinutes;
      }
    });

    db.close();

    state = state.copyWith(frequentStoppageFourthColumnData: mergedIntervals.values.toList());
  }


  Future<void> getFrequentStoppageFifthColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');

    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      final differenceInMinutes = end.difference(start).inSeconds;

      var merged = false;
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart.add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] = newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }

      if (!merged) {
        mergedIntervals[start] = differenceInMinutes;
      }
    });

    db.close();

    state = state.copyWith(frequentStoppageFifthColumnData: mergedIntervals.values.toList());
  }


  Future<void> getToolChangeStoppageFirstColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
            .eq('section', section)
            .and(where.eq('part', part))
            .and(where.eq('date', date))
            .and(where.eq('shift', shift))
            .and(where.eq('amOrPm', amPm))
            .and(where.eq('item', item))
            .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(toolChangeStoppageFirstColumnData: mergedIntervals.values.toList());
  }
  Future<void> getToolChangeStoppageSecondColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(toolChangeStoppageSecondColumnData: mergedIntervals.values.toList());
  }

  Future<void> getToolChangeStoppageThirdColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(toolChangeStoppageThirdColumnData: mergedIntervals.values.toList());
  }

  Future<void> getToolChangeStoppageFourthColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(toolChangeStoppageFourthColumnData: mergedIntervals.values.toList());
  }

  Future<void> getToolChangeStoppageFifthColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(toolChangeStoppageFifthColumnData: mergedIntervals.values.toList());
  }

  Future<void> getQualityResponseTimeFirstColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(qualityResponseTimeFirstColumnData: mergedIntervals.values.toList());
  }

  Future<void> getQualityResponseTimeSecondColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(qualityResponseTimeSecondColumnData: mergedIntervals.values.toList());
  }

  Future<void> getQualityResponseTimeThirdColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(qualityResponseTimeThirdColumnData: mergedIntervals.values.toList());
  }

  Future<void> getQualityResponseTimeFourthColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(qualityResponseTimeFourthColumnData: mergedIntervals.values.toList());
  }

  Future<void> getQualityResponseTimeFifthColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(qualityResponseTimeFifthColumnData: mergedIntervals.values.toList());
  }

  Future<void> getPmTimeFirstColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(pmTimeFirstColumnData: mergedIntervals.values.toList());
  }

  Future<void> getPmTimeSecondColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(pmTimeSecondColumnData: mergedIntervals.values.toList());
  }

  Future<void> getPmTimeThirdColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(pmTimeThirdColumnData: mergedIntervals.values.toList());
  }

  Future<void> getPmTimeFourthColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(pmTimeFourthColumnData: mergedIntervals.values.toList());
  }

  Future<void> getPmTimeFifthColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(pmTimeFifthColumnData: mergedIntervals.values.toList());
  }

  Future<void> getMaintenanceRepairStoppageFirstColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(maintenanceRepairStoppageFirstColumnData: mergedIntervals.values.toList());
  }

  Future<void> getMaintenanceRepairStoppageSecondColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(maintenanceRepairStoppageSecondColumnData: mergedIntervals.values.toList());
  }

  Future<void> getMaintenanceRepairStoppageThirdColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(maintenanceRepairStoppageThirdColumnData: mergedIntervals.values.toList());
  }

  Future<void> getMaintenanceRepairStoppageFourthColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(maintenanceRepairStoppageFourthColumnData: mergedIntervals.values.toList());
  }

  Future<void> getMaintenanceRepairStoppageFifthColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(maintenanceRepairStoppageFifthColumnData: mergedIntervals.values.toList());
  }

  Future<void> getWaitStoppageFirstColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(waitStoppageFirstColumnData: mergedIntervals.values.toList());
  }

  Future<void> getWaitStoppageSecondColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(waitStoppageSecondColumnData: mergedIntervals.values.toList());
  }

  Future<void> getWaitStoppageThirdColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(waitStoppageThirdColumnData: mergedIntervals.values.toList());
  }

  Future<void> getWaitStoppageFourthColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(waitStoppageFourthColumnData: mergedIntervals.values.toList());
  }

  Future<void> getWaitStoppageFifthColumnData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String item,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('handle');
    // キーに開始時間、valueに開始と終了時間の差分
    final mergedIntervals = <DateTime, int>{};

    await collection
        .find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('item', item))
        .and(where.eq('cellAndModel', cellAndModel)))
        .forEach((res) {
      final start = DateTime.parse(res['start']);
      final end = DateTime.parse(res['end']);
      // 差の時間を分で算出
      final differenceInMinutes = end.difference(start);
      // マージ処理
      var merged = false;
      // 開始時間をリストに変換
      for (final intervalStart in mergedIntervals.keys.toList()) {
        final intervalEnd = intervalStart
            .add(Duration(seconds: mergedIntervals[intervalStart]!));
        if (start.isBefore(intervalEnd) && end.isAfter(intervalStart)) {
          // 重複する時間間隔がある場合、終了時間を更新
          final newEnd = end.isAfter(intervalEnd) ? end : intervalEnd;
          mergedIntervals[intervalStart] =
              newEnd.difference(intervalStart).inSeconds;
          merged = true;
          break;
        }
      }
      // mergedがfalseならそのままこの処理
      if (!merged) {
        // 重複しない時間間隔を追加
        mergedIntervals[start] = differenceInMinutes.inSeconds;
      }
    });
    // データをstateに追加
    db.close();
    state = state.copyWith(waitStoppageFifthColumnData: mergedIntervals.values.toList());
  }
  void toggleCheckbox(bool value) {
    state = state.copyWith(notCheckEnd: value);
  }
}
