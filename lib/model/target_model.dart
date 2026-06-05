import 'package:mongo_dart/mongo_dart.dart';
import '../constant/string.dart';
import '../importer.dart';

// 以下はriverpodのモデル
final targetProvider = ChangeNotifierProvider((ref) => TargetModel());

class TargetModel extends ChangeNotifier {
  String host = Platform.environment['MONGO_DART_DRIVER_HOST'] ?? ipAddress;
  String port = Platform.environment['MONGO_DART_DRIVER_PORT'] ?? portNumber;

  DateTime selectedDate = DateTime.now();
  List<int> targetData = [];
  List<DateTime> monthList = [];

  Future<void> getYearMonth({required year, required month}) async {
    final selectedDate = DateTime(year, month);
    final lastDateThisMonth =
        DateTime(selectedDate.year, selectedDate.month + 1, 1)
            .subtract(const Duration(days: 1));
    final firstDateThisMonth =
        DateTime(selectedDate.year, selectedDate.month, 1);
    monthList = List<DateTime>.generate(lastDateThisMonth.day,
        (i) => firstDateThisMonth.add(Duration(days: i)));
    notifyListeners();
  }

  Future<void> sendData({
    required BuildContext context,
    required String section,
    required String part,
    required DateTime date,
    // required String amPm,
    // required String shift,
    required int dateYear,
    required int dateMonth,
    required int dateDay,
    required String target,
  }) async {
    try {
      final db = Db('mongodb://$host:$port/4ki');
      await db.open();
      // db削除
      // await db.drop();
      final collection = db.collection('targetCount');
      await collection.insertMany([
        {
          'section': section,
          'part': part,
          'date': date.toString(),
          'year': dateYear,
          'month': dateMonth,
          'day': dateDay,
          // 'shift': shift,
          // 'amOrPm': amPm,
          'targetCount': int.parse(target),
        },
      ]);
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('送信が完了しました'),
        backgroundColor: Colors.green,
      ));
      await db.close();
      notifyListeners();
    } catch (e) {
      debugPrint(e.toString());
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('送信エラーが発生'),
        backgroundColor: Colors.redAccent,
      ));
    }
  }

  Future<void> selectNowDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2025),
    );

    if (picked != null) {
      selectedDate = picked;
    }
    notifyListeners();
  }

  Future<void> getTargetDataToList({
    required String section,
    required String part,
    // 数字のみ
    required int year,
    required int month,
    // required int day,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('targetCount');
    targetData.clear();

    // DBから部署、部品、日付、シフト一致したデータを取得
    for (int i = 1; i < monthList.length + 1; i++) {
      // 検索条件
      final cursor = collection.find(where
          .eq('section', section)
          .and(where.eq('part', part))
          .and(where.eq('year', year))
          .and(where.eq('month', month))
          .and(where.eq('day', i)));
      // クエリ結果をリスト化
      final results = await cursor.toList();
      // クエリ結果が空なら
      if (results.isEmpty) {
        targetData.add(0);
      } else {
        // 有ればリストに入れていく
        // lastは最後の要素を取得　一番最後に送信したデータを最新とする為　データを残しておきたい
        final lastResult = results.last;
        targetData.add(lastResult['targetCount']);
        notifyListeners();
      }
    }
    await db.close();
    notifyListeners();
  }
}
