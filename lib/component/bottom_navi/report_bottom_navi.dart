import 'package:aggregate/component/bottom_navi/report_bottom_navi_items.dart';
import 'package:aggregate/notifiers/bottom_navi_notifier.dart';

import '../../importer.dart';

class BottomNavi extends ConsumerWidget {
  const BottomNavi({Key? key, required this.bottomNaviNotifier})
      : super(key: key);
  final BottomNaviNotifier bottomNaviNotifier;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bottomData = ref.watch(bottomProvider);
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      items: bottomNaviBarElements,
      // 選んだインデックスをbottommodelに通知
      currentIndex: bottomData.currentIndex,
      // タップした時のインデックスをmodelに通知
      onTap: (index) => bottomNaviNotifier.onTabTapped(index: index),
    );
  }
}
