import 'package:aggregate/importer.dart';
import 'package:aggregate/notifiers/bottom_navi_notifier.dart';
import 'package:aggregate/view/data_view_screen.dart';
import 'package:aggregate/view/input_screen.dart';
import '../component/bottom_navi/report_bottom_navi.dart';

class ReportScreen extends ConsumerWidget {
  const ReportScreen(
      this.sectionData, this.partData, this.ctData, this.utilizationData,
      {Key? key})
      : super(key: key);
  final String sectionData;
  final String partData;
  final String ctData;
  final String utilizationData;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bottomData = ref.watch(bottomProvider);
    final bottomNotifier = ref.read(bottomProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        title: Text('$partData出来高日報'),
      ),
      body: PageView(
        controller: bottomData.pageController,
        onPageChanged: (index) => bottomNotifier.onPageChanged(index: index),
        children: [
          InputScreen(sectionData, partData, ctData, utilizationData),
          DataViewScreen(sectionData, partData, ctData, utilizationData)
        ],
      ),
      bottomNavigationBar: BottomNavi(
        bottomNaviNotifier: bottomNotifier,
      ),
    );
  }
}
