import 'package:aggregate/importer.dart';
import 'package:aggregate/models/report_model.dart';
import 'package:mongo_dart/mongo_dart.dart';
import '../constant/string.dart';
import '../models/excluded_time.dart';

final reportProvider = StateNotifierProvider<ReportNotifier, ReportData>(
    (ref) => ReportNotifier());

class ReportNotifier extends StateNotifier<ReportData> {
  ReportNotifier()
      : super(ReportData(
          partData: const [],
          sectionList: const [],
          dateList: const [],
          selectedDate: DateTime.now(),
          shiftSelectedValue: 'A',
          amOrPmSelectedValue: '昼',
          itemSelectedValue: '未選択',
          startSelectedTime: DateTime.now(),
          endSelectedTime: DateTime.now(),
          factoryStartTime: DateTime.now(),
          factoryEndTime: DateTime.now(),
          factoryTodayTime: 0,
          human: '',
          humanHelper: '',
          humanController: TextEditingController(text: ''),
          humanHelperController: TextEditingController(text: ''),
        ));

  String host = Platform.environment['MONGO_DART_DRIVER_HOST'] ?? ipAddress;
  String port = Platform.environment['MONGO_DART_DRIVER_PORT'] ?? portNumber;

  Future<void> sendData({
    required BuildContext context,
    required String section,
    required String part,
    // required String total,
    // required String goodCount,
    // required String ngCount,
    required String date,
    required String amPm,
    required String shift,
    required String name,
    required String name2,
    required int dateYear,
    required int dateMonth,
    required int dateDay,
  }) async {
    state = state.copyWith(
      partData: [],
      sectionList: [],
      dateList: [],
    );

    try {
      final db = Db('mongodb://$host:$port/4ki');
      await db.open();

      final collection = db.collection('okAndNg');
      // ここはupsertNG データを蓄積しておきたい　念の為
      // 総数、良品、NGデータ取得値は最後に送ったデータを持ってこれるようにしている
      await collection.insertMany([
        {
          'section': section,
          'part': part,
          'date': date.toString(),
          'year': dateYear,
          'month': dateMonth,
          'day': dateDay,
          'amOrPm': amPm,
          'shift': shift,
          'name': name,
          'name2': name2,
          // 'total': int.parse(total),
          // 'goodCount': int.parse(goodCount),
          // 'ngCount': int.parse(ngCount),
        },
      ]);
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('送信が完了しました'),
          backgroundColor: Colors.green,
        ),
      );

      await db.close();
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

  Future<void> sendFactoryTime(
      {required String section,
      required String part,
      required String date,
      required String shift,
      required String amPm,
      required DateTime startTime,
      required DateTime endTime}) async {
    List<TimeRange> excludedRanges = [
      // 日勤の除外時間
      TimeRange(startHour: 10, startMinute: 5, endHour: 10, endMinute: 15),
      TimeRange(startHour: 12, startMinute: 0, endHour: 13, endMinute: 15),
      TimeRange(startHour: 15, startMinute: 0, endHour: 15, endMinute: 10),
      TimeRange(startHour: 17, startMinute: 10, endHour: 17, endMinute: 20),

      // 夜勤の除外時間
      TimeRange(startHour: 22, startMinute: 30, endHour: 22, endMinute: 40),
      TimeRange(
          startHour: 24 + 0, startMinute: 30, endHour: 24 + 1, endMinute: 30),
      TimeRange(
          startHour: 24 + 3, startMinute: 0, endHour: 24 + 3, endMinute: 10),
      TimeRange(
          startHour: 24 + 4, startMinute: 30, endHour: 24 + 4, endMinute: 40),
    ];
    Duration totalDuration =
        calculateTotalDuration(startTime, endTime, excludedRanges);
    int totalDurationInMinutes = totalDuration.inMinutes;
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('factory_time');
    final filter = where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm));
    final update =
        ModifierBuilder().set('factory_time', totalDurationInMinutes);
    await collection.updateOne(filter, update, upsert: true);
    await db.close();
  }

  Future<void> getFactoryTime({
    required String section,
    required String part,
    required String date,
    required String shift,
    required String amPm,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    int newData = 0;
    final collection = db.collection('factory_time');
    await collection
        .find(where
            .eq('section', section)
            .and(where.eq('part', part))
            .and(where.eq('date', date))
            .and(where.eq('shift', shift))
            .and(where.eq('amOrPm', amPm)))
        .forEach((res) {
      newData = res['factory_time'];
    });
    state = state.copyWith(factoryTodayTime: newData);
  }

  Future<void> getHumanData({
    required String section,
    required String part,
    required String date,
    required String shift,
    required String amPm,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    String newData = '';
    String newData2 = '';
    final collection = db.collection('okAndNg');
    await collection
        .find(where
            .eq('section', section)
            .and(where.eq('part', part))
            .and(where.eq('date', date))
            .and(where.eq('shift', shift))
            .and(where.eq('amOrPm', amPm)))
        .forEach((res) {
        newData = res['name'];
        newData2 = res['name2'];
    });
    state = state.copyWith(humanController: TextEditingController(text: newData));
    state = state.copyWith(humanHelperController: TextEditingController(text: newData2));
    db.close();
  }

  // date picker
  void changeSelectedDate(DateTime picked) {
    state = state.copyWith(selectedDate: picked);
  }

  // シフトドロップダウン用
  Future<void> shiftChange({required String value}) async {
    state = state.copyWith(shiftSelectedValue: value);
  }

  // 昼夜ドロップダウン用
  Future<void> amPmChange({required String value}) async {
    state = state.copyWith(amOrPmSelectedValue: value);
  }

  // 対応項目ドロップダウン用
  Future<void> stateChange({required String value}) async {
    state = state.copyWith(itemSelectedValue: value);
  }

  // 対応開始
  void startTimeChange({required DateTime date}) {
    state = state.copyWith(startSelectedTime: date);
  }

  // 対応終了
  void endTimeChange({required DateTime date}) {
    state = state.copyWith(endSelectedTime: date);
  }

  // 作業開始
  void factoryStartTime({required DateTime date}) {
    state = state.copyWith(factoryStartTime: date);
  }

  // 作業終了
  void factoryEndTime({required DateTime date}) {
    state = state.copyWith(factoryEndTime: date);
  }
}
