import 'package:aggregate/importer.dart';

@immutable
class BottomNaviData {
  const BottomNaviData(
      {required this.currentIndex, required this.pageController});
  final int currentIndex;
  final PageController pageController;
  BottomNaviData copyWith({
    int? currentIndex,
    PageController? pageController,
  }) {
    return BottomNaviData(
        currentIndex: currentIndex ?? this.currentIndex,
        pageController: pageController ?? this.pageController);
  }
}
