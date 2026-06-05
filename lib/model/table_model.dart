import 'package:aggregate/constant/string.dart';

import '../importer.dart';
import 'package:mongo_dart/mongo_dart.dart';

final tableProvider = ChangeNotifierProvider((ref) => TableModel());

class TableModel extends ChangeNotifier {
  String host = Platform.environment['MONGO_DART_DRIVER_HOST'] ?? ipAddress;
  String port = Platform.environment['MONGO_DART_DRIVER_PORT'] ?? portNumber;
  // final db = Db('mongodb://$host:$port/4ki');
  List<DateTime> monthList = [];
  DateTime selectedDate = DateTime.now();
  final nowMonth = DateTime.now().month;

  String monthSelectedValue = DateTime.now().month.toString();
  String yearSelectedValue = DateTime.now().year.toString();

  // データ取得格納リスト
  List<int> totalAmData = [];
  List<int> okAmData = [];
  List<int> ngAmData = [];

  List<int> totalPmData = [];
  List<int> okPmData = [];
  List<int> ngPmData = [];

  List<int> cumulativeList = [];

  // 選択に対応した年月の日一覧を取得する関数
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

  void dropYearChange({required String value}) {
    yearSelectedValue = value;
    notifyListeners();
  }

  void dropMonthChange({required String value}) {
    monthSelectedValue = value;
    notifyListeners();
  }

  Future<void> getAmDataToList({
    required String section,
    required String part,
    required String amPm,
    // 数字のみ
    required int year,
    required int month,
    // required int day,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('okAndNg');
    totalAmData.clear();
    okAmData.clear();
    ngAmData.clear();

    // DBから部署、部品、日付、シフト一致したデータを取得
    for (int i = 1; i < monthList.length + 1; i++) {
      // 検索条件
      final cursor = collection.find(where
          .eq('section', section)
          .and(where.eq('part', part))
          .and(where.eq('year', year))
          .and(where.eq('month', month))
          .and(where.eq('day', i))
          .and(where.eq('amOrPm', amPm)));
      // クエリ結果をリスト化
      final results = await cursor.toList();
      // クエリ結果が空なら
      if (results.isEmpty) {
        totalAmData.add(0);
        okAmData.add(0);
        ngAmData.add(0);
      } else {
        // 有ればリストに入れていく
        // lastは最後の要素を取得　一番最後に送信したデータを最新とする為　データを残しておきたい
        final lastResult = results.last;
        totalAmData.add(lastResult['total']);
        okAmData.add(lastResult['goodCount']);
        ngAmData.add(lastResult['ngCount']);
        notifyListeners();
      }
    }
    await db.close();
    notifyListeners();
  }

  Future<void> getPmDataToList({
    required String section,
    required String part,
    required String amPm,
    // 数字のみ
    required int year,
    required int month,
    // required int day,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('okAndNg');
    totalPmData.clear();
    okPmData.clear();
    ngPmData.clear();

    // DBから部署、部品、日付、シフト一致したデータを取得
    for (int i = 1; i < monthList.length + 1; i++) {
      // 検索条件
      final cursor = collection.find(where
          .eq('section', section)
          .and(where.eq('part', part))
          .and(where.eq('year', year))
          .and(where.eq('month', month))
          .and(where.eq('day', i))
          .and(where.eq('amOrPm', amPm)));
      // クエリ結果をリスト化
      final results = await cursor.toList();
      // クエリ結果が空なら
      if (results.isEmpty) {
        totalPmData.add(0);
        okPmData.add(0);
        ngPmData.add(0);
      } else {
        // 有ればリストに入れていく
        // lastは最後の要素を取得　一番最後に送信したデータを最新とする為　データを残しておきたい
        final lastResult = results.last;
        totalPmData.add(lastResult['total']);
        okPmData.add(lastResult['goodCount']);
        ngPmData.add(lastResult['ngCount']);
        notifyListeners();
      }
    }
    await db.close();
    notifyListeners();
  }

  Future<void> cumulativeOkCount() async {
    int sum = 0;
    cumulativeList.clear();
    for (int i = 0; i < monthList.length; i++) {
      sum += okAmData[i] + okPmData[i];
      cumulativeList.add(sum);
    }
    notifyListeners();
  }
}
