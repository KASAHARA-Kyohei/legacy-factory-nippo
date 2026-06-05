import 'package:aggregate/view/listview/section_list_for_dropdown.dart';
import 'package:aggregate/view/listview/section_list_for_report.dart';
import 'package:aggregate/view/start_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:aggregate/view/add_page.dart';

void main() {
  testWidgets('StartPage ウィジェットのテスト', (WidgetTester tester) async {
    // StartPage をウィジェットツリーに追加してテストを開始
    await tester.pumpWidget(
      const MaterialApp(
        home: StartPage(),
      ),
    );

    // AppBarのテキストをチェック
    expect(find.text('日報アプリ'), findsOneWidget);

    // 左上のコンテナをタップして画面遷移をシミュレーション
    await tester.tap(find.byType(StartPage).first);
    await tester.pumpAndSettle();

    // シミュレートした画面遷移先のウィジェットをチェック
    expect(find.byType(SectionListForReport), findsOneWidget);

    // 右上のコンテナをタップして画面遷移をシミュレーション
    await tester.tap(find.byKey(const ValueKey('rightTopContainer')));
    await tester.pumpAndSettle();

    // シミュレートした画面遷移先のウィジェットをチェック
    expect(find.byType(SectionListForDropdown), findsOneWidget);

    // 左下のコンテナをタップして画面遷移をシミュレーション
    await tester.tap(find.byKey(const ValueKey('leftBottomContainer')));
    await tester.pumpAndSettle();

    // シミュレートした画面遷移先のウィジェットをチェック
    expect(find.byType(AddPage), findsOneWidget);

    // 右下のコンテナをタップしてアラートダイアログを表示するシミュレーション
    await tester.tap(find.byKey(const ValueKey('rightBottomContainer')));
    await tester.pumpAndSettle();

    // アラートダイアログが表示されたことをチェック
    expect(find.text('メンテ中'), findsOneWidget);
    expect(find.text('現在メンテナンス中です。ご迷惑をおかけして申し訳ありません。'), findsOneWidget);

    // アラートダイアログの閉じるボタンをタップしてダイアログを閉じるシミュレーション
    await tester.tap(find.text('閉じる'));
    await tester.pumpAndSettle();

    // アラートダイアログが閉じられたことをチェック
    expect(find.text('メンテ中'), findsNothing);
    expect(find.text('現在メンテナンス中です。ご迷惑をおかけして申し訳ありません。'), findsNothing);
  });
}
