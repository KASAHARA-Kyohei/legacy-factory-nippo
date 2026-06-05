import 'package:aggregate/importer.dart';
import 'package:aggregate/models/bottom_navi_model.dart';

final bottomProvider =
    StateNotifierProvider<BottomNaviNotifier, BottomNaviData>(
        (ref) => BottomNaviNotifier());

class BottomNaviNotifier extends StateNotifier<BottomNaviData> {
  BottomNaviNotifier()
      : super(BottomNaviData(
            currentIndex: 0, pageController: PageController(initialPage: 0)));

  void onPageChanged({required int index}) {
    state = state.copyWith(
      currentIndex: index,
      pageController: PageController(initialPage: index),
    );
  }

  // void onTabTapped({required int index}) {
  //   final newPageController = PageController(initialPage: index);
  //   state = state.copyWith(pageController: newPageController);
  //   state.pageController.animateToPage(index,
  //       duration: const Duration(microseconds: 300), curve: Curves.easeIn);
  // }
  void onTabTapped({required int index}) {
    // 既存の state.pageController があれば、それを使う
    // 無ければ新しく作成
    final newPageController = state.pageController;

    // state の pageController を更新
    state = state.copyWith(pageController: newPageController);

    // PageView における index に対応するページにアニメーションで移動
    state.pageController.animateToPage(index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn);
  }


}
