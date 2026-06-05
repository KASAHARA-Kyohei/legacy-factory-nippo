import 'package:aggregate/importer.dart';
import 'package:aggregate/models/ng_data_moel.dart';
import 'package:mongo_dart/mongo_dart.dart';

import '../component/base_icon_button.dart';
import '../constant/string.dart';

final ngProvider =
    StateNotifierProvider<NgNotifier, NgData>((ref) => NgNotifier());

class NgNotifier extends StateNotifier<NgData> {
  NgNotifier()
      : super(const NgData(
            ngData: [],
            ngCount: [],
            ngProcessSelectedValue: '未選択',
            firstColumnOutProcess: 0,
            secondColumnOutProcess: 0,
            thirdColumnOutProcess: 0,
            fourthColumnOutProcess: 0,
            fifthColumnOutProcess: 0,
            firstTpColumn: 0,
            secondTpColumn: 0,
            thirdTpColumn: 0,
            fourthTpColumn: 0,
            fifthTpColumn: 0,
            firstColumnInProcess: 0,
            secondColumnInProcess: 0,
            thirdColumnInProcess: 0,
            fourthColumnInProcess: 0,
            fifthColumnInProcess: 0));

  String host = Platform.environment['MONGO_DART_DRIVER_HOST'] ?? ipAddress;
  String port = Platform.environment['MONGO_DART_DRIVER_PORT'] ?? portNumber;

  Future<void> sendData({
    required BuildContext context,
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String detail,
    required String cellAndModel,
    required String discoveryProcess,
    required String process,
    required String ngCount,
    required String remarks,
  }) async {
    try {
      final db = Db('mongodb://$host:$port/4ki');
      await db.open();

      final collection = db.collection('ngData');
      // ここはupsertNG データを蓄積しておきたい　念の為
      await collection.insertMany([
        {
          'section': section,
          'part': part,
          'date': date.toString(),
          'amOrPm': amPm,
          'shift': shift,
          'detail': detail,
          'discoveryProcess': discoveryProcess,
          'process': process,
          'ngCount': ngCount,
          'remarks': remarks,
          'cellAndModel': cellAndModel,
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

  Future<void> getNgData({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('ngData');
    final ngData = <Map>[];

    await collection.find(where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))).forEach((res) {
      ngData.add(res);
    });

    state = state.copyWith(ngData: ngData);

    await db.close();
  }
  Future<void> deleteData({
    required BuildContext context,
    required ObjectId id,
  }) async {
    try {
      final db = Db('mongodb://$host:$port/4ki');
      await db.open();
      final collection = db.collection('ngData');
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

  // 工程外不良を絞り込んで取得する関数
  Future<int> getNgFirstColumnTotalCount({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String process,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('ngData');
    final query = where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('process', process))
        .and(where.eq('cellAndModel', cellAndModel));

    try {
      final sum = await collection
          .find(query)
          .fold<int>(0, (sum, res) {
        final ngCountValue = res['ngCount'];
        if (ngCountValue != null) {
          final ngCount = int.tryParse(ngCountValue) ?? 0;
          return sum + ngCount;
        }
        return sum;
      });

      state = state.copyWith(firstColumnOutProcess: sum);
      return sum;
    } catch (e) {
      // エラーハンドリング
      print('エラーが発生しました: $e');
      rethrow; // 必要に応じて例外をスローする
    } finally {
      await db.close();
    }
  }


  Future<int> getNgSecondColumnTotalCount({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String process,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('ngData');
    final query = where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('process', process))
        .and(where.eq('cellAndModel', cellAndModel));

    try {
      final sum = await collection
          .find(query)
          .fold<int>(0, (sum, res) {
        final ngCountValue = res['ngCount'];
        if (ngCountValue != null) {
          final ngCount = int.tryParse(ngCountValue) ?? 0;
          return sum + ngCount;
        }
        return sum;
      });

      state = state.copyWith(secondColumnOutProcess: sum);
      return sum;
    } catch (e) {
      // エラーハンドリング
      print('エラーが発生しました: $e');
      rethrow; // 必要に応じて例外をスローする
    } finally {
      await db.close();
    }
  }

  Future<int> getNgThirdColumnTotalCount({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String process,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('ngData');
    final query = where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('process', process))
        .and(where.eq('cellAndModel', cellAndModel));

    try {
      final sum = await collection
          .find(query)
          .fold<int>(0, (sum, res) {
        final ngCountValue = res['ngCount'];
        if (ngCountValue != null) {
          final ngCount = int.tryParse(ngCountValue) ?? 0;
          return sum + ngCount;
        }
        return sum;
      });

      state = state.copyWith(thirdColumnOutProcess: sum);
      return sum;
    } catch (e) {
      // エラーハンドリング
      print('エラーが発生しました: $e');
      rethrow; // 必要に応じて例外をスローする
    } finally {
      await db.close();
    }
  }

  Future<int> getNgFourthColumnTotalCount({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String process,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('ngData');
    final query = where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('process', process))
        .and(where.eq('cellAndModel', cellAndModel));

    try {
      final sum = await collection
          .find(query)
          .fold<int>(0, (sum, res) {
        final ngCountValue = res['ngCount'];
        if (ngCountValue != null) {
          final ngCount = int.tryParse(ngCountValue) ?? 0;
          return sum + ngCount;
        }
        return sum;
      });

      state = state.copyWith(fourthColumnOutProcess: sum);
      return sum;
    } catch (e) {
      // エラーハンドリング
      print('エラーが発生しました: $e');
      rethrow; // 必要に応じて例外をスローする
    } finally {
      await db.close();
    }
  }

  Future<int> getNgFifthColumnTotalCount({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String process,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('ngData');
    final query = where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('process', process))
        .and(where.eq('cellAndModel', cellAndModel));

    try {
      final sum = await collection
          .find(query)
          .fold<int>(0, (sum, res) {
        final ngCountValue = res['ngCount'];
        if (ngCountValue != null) {
          final ngCount = int.tryParse(ngCountValue) ?? 0;
          return sum + ngCount;
        }
        return sum;
      });

      state = state.copyWith(fifthColumnOutProcess: sum);
      return sum;
    } catch (e) {
      // エラーハンドリング
      print('エラーが発生しました: $e');
      rethrow; // 必要に応じて例外をスローする
    } finally {
      await db.close();
    }
  }

  Future<int> getNgFirstColumnTotalTpCount({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String process,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('ngData');
    final query = where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('process', process))
        .and(where.eq('cellAndModel', cellAndModel));

    try {
      final sum = await collection
          .find(query)
          .fold<int>(0, (sum, res) {
        final ngCountValue = res['ngCount'];
        if (ngCountValue != null) {
          final ngCount = int.tryParse(ngCountValue) ?? 0;
          return sum + ngCount;
        }
        return sum;
      });

      state = state.copyWith(firstTpColumn: sum);
      return sum;
    } catch (e) {
      // エラーハンドリング
      print('エラーが発生しました: $e');
      rethrow; // 必要に応じて例外をスローする
    } finally {
      await db.close();
    }
  }

  Future<int> getNgSecondColumnTotalTpCount({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String process,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('ngData');
    final query = where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('process', process))
        .and(where.eq('cellAndModel', cellAndModel));

    try {
      final sum = await collection
          .find(query)
          .fold<int>(0, (sum, res) {
        final ngCountValue = res['ngCount'];
        if (ngCountValue != null) {
          final ngCount = int.tryParse(ngCountValue) ?? 0;
          return sum + ngCount;
        }
        return sum;
      });

      state = state.copyWith(secondTpColumn: sum);
      return sum;
    } catch (e) {
      // エラーハンドリング
      print('エラーが発生しました: $e');
      rethrow; // 必要に応じて例外をスローする
    } finally {
      await db.close();
    }
  }

  Future<int> getNgThirdColumnTotalTpCount({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String process,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('ngData');
    final query = where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('process', process))
        .and(where.eq('cellAndModel', cellAndModel));

    try {
      final sum = await collection
          .find(query)
          .fold<int>(0, (sum, res) {
        final ngCountValue = res['ngCount'];
        if (ngCountValue != null) {
          final ngCount = int.tryParse(ngCountValue) ?? 0;
          return sum + ngCount;
        }
        return sum;
      });

      state = state.copyWith(thirdTpColumn: sum);
      return sum;
    } catch (e) {
      // エラーハンドリング
      print('エラーが発生しました: $e');
      rethrow; // 必要に応じて例外をスローする
    } finally {
      await db.close();
    }
  }

  Future<int> getNgFourthColumnTotalTpCount({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String process,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('ngData');
    final query = where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('process', process))
        .and(where.eq('cellAndModel', cellAndModel));

    try {
      final sum = await collection
          .find(query)
          .fold<int>(0, (sum, res) {
        final ngCountValue = res['ngCount'];
        if (ngCountValue != null) {
          final ngCount = int.tryParse(ngCountValue) ?? 0;
          return sum + ngCount;
        }
        return sum;
      });

      state = state.copyWith(fourthTpColumn: sum);
      return sum;
    } catch (e) {
      // エラーハンドリング
      print('エラーが発生しました: $e');
      rethrow; // 必要に応じて例外をスローする
    } finally {
      await db.close();
    }
  }

  Future<int> getNgFifthColumnTotalTpCount({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String process,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('ngData');
    final query = where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('process', process))
        .and(where.eq('cellAndModel', cellAndModel));

    try {
      final sum = await collection
          .find(query)
          .fold<int>(0, (sum, res) {
        final ngCountValue = res['ngCount'];
        if (ngCountValue != null) {
          final ngCount = int.tryParse(ngCountValue) ?? 0;
          return sum + ngCount;
        }
        return sum;
      });

      state = state.copyWith(fifthTpColumn: sum);
      return sum;
    } catch (e) {
      // エラーハンドリング
      print('エラーが発生しました: $e');
      rethrow; // 必要に応じて例外をスローする
    } finally {
      await db.close();
    }
  }
  // 工程内不良を絞り込んで取得する関数
  Future<int> getNgFirstColumnTotalInProcessCount({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String process,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('ngData');
    final query = where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('process', process))
        .and(where.eq('cellAndModel', cellAndModel));

    try {
      final sum = await collection
          .find(query)
          .fold<int>(0, (sum, res) {
        final ngCountValue = res['ngCount'];
        if (ngCountValue != null) {
          final ngCount = int.tryParse(ngCountValue) ?? 0;
          return sum + ngCount;
        }
        return sum;
      });

      state = state.copyWith(firstColumnInProcess: sum);
      return sum;
    } catch (e) {
      // エラーハンドリング
      print('エラーが発生しました: $e');
      rethrow; // 必要に応じて例外をスローする
    } finally {
      await db.close();
    }
  }

  Future<int> getNgSecondColumnTotalInProcessCount({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String process,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('ngData');
    final query = where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('process', process))
        .and(where.eq('cellAndModel', cellAndModel));

    try {
      final sum = await collection
          .find(query)
          .fold<int>(0, (sum, res) {
        final ngCountValue = res['ngCount'];
        if (ngCountValue != null) {
          final ngCount = int.tryParse(ngCountValue) ?? 0;
          return sum + ngCount;
        }
        return sum;
      });

      state = state.copyWith(secondColumnInProcess: sum);
      return sum;
    } catch (e) {
      // エラーハンドリング
      print('エラーが発生しました: $e');
      rethrow; // 必要に応じて例外をスローする
    } finally {
      await db.close();
    }
  }

  Future<int> getNgThirdColumnTotalInProcessCount({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String process,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('ngData');
    final query = where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('process', process))
        .and(where.eq('cellAndModel', cellAndModel));

    try {
      final sum = await collection
          .find(query)
          .fold<int>(0, (sum, res) {
        final ngCountValue = res['ngCount'];
        if (ngCountValue != null) {
          final ngCount = int.tryParse(ngCountValue) ?? 0;
          return sum + ngCount;
        }
        return sum;
      });

      state = state.copyWith(thirdColumnInProcess: sum);
      return sum;
    } catch (e) {
      // エラーハンドリング
      print('エラーが発生しました: $e');
      rethrow; // 必要に応じて例外をスローする
    } finally {
      await db.close();
    }
  }

  Future<int> getNgFourthColumnTotalInProcessCount({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String process,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('ngData');
    final query = where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('process', process))
        .and(where.eq('cellAndModel', cellAndModel));

    try {
      final sum = await collection
          .find(query)
          .fold<int>(0, (sum, res) {
        final ngCountValue = res['ngCount'];
        if (ngCountValue != null) {
          final ngCount = int.tryParse(ngCountValue) ?? 0;
          return sum + ngCount;
        }
        return sum;
      });

      state = state.copyWith(fourthColumnInProcess: sum);
      return sum;
    } catch (e) {
      // エラーハンドリング
      print('エラーが発生しました: $e');
      rethrow; // 必要に応じて例外をスローする
    } finally {
      await db.close();
    }
  }

  Future<int> getNgFifthColumnTotalInProcessCount({
    required String section,
    required String part,
    required String date,
    required String amPm,
    required String shift,
    required String process,
    required String cellAndModel,
  }) async {
    final db = Db('mongodb://$host:$port/4ki');
    await db.open();
    final collection = db.collection('ngData');
    final query = where
        .eq('section', section)
        .and(where.eq('part', part))
        .and(where.eq('date', date))
        .and(where.eq('shift', shift))
        .and(where.eq('amOrPm', amPm))
        .and(where.eq('process', process))
        .and(where.eq('cellAndModel', cellAndModel));

    try {
      final sum = await collection
          .find(query)
          .fold<int>(0, (sum, res) {
        final ngCountValue = res['ngCount'];
        if (ngCountValue != null) {
          final ngCount = int.tryParse(ngCountValue) ?? 0;
          return sum + ngCount;
        }
        return sum;
      });

      state = state.copyWith(fifthColumnInProcess: sum);
      return sum;
    } catch (e) {
      // エラーハンドリング
      print('エラーが発生しました: $e');
      rethrow; // 必要に応じて例外をスローする
    } finally {
      await db.close();
    }
  }

  Future <void> ngProcessChange({required String value}) async {
    state = state.copyWith(ngProcessSelectedValue: value);
  }
}
