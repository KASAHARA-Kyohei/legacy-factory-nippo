import 'package:aggregate/notifiers/report_notifier.dart';
import '../importer.dart';
import '../models/part_moel.dart';
import '../models/report_model.dart';
import '../notifiers/handle_notifier.dart';
import '../notifiers/ng_data_notifier.dart';
import 'base_icon_button.dart';

class NgCountGetButton extends ConsumerWidget {
  const NgCountGetButton({
    super.key,
    required this.sectionData,
    required this.partData,
    required this.reportData,
    required this.partDataProvider,
  });

  final String sectionData;
  final String partData;
  final ReportData reportData;
  final PartData partDataProvider;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return BaseIconButton(
        onPressed: () async {
          final handleNotifier = ref.read(handleProvider.notifier);
          final ngNotifier = ref.read(ngProvider.notifier);
          final reportNotifier = ref.read(reportProvider.notifier);
          await ngNotifier.getNgData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue);
          // print(ngData.ngData);
          // 1列目の非可動時間を求める
          await handleNotifier.getNotOperatedStoppageFirstColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.firstColumn,
              item: '非可動時間');
          // 2列目の非可動時間を求める
          await handleNotifier.getNotOperatedStoppageSecondColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.secondColumn,
              item: '非可動時間');
          // 3列目の非可動時間を求める
          await handleNotifier.getNotOperatedStoppageThirdColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.thirdColumn,
              item: '非可動時間');
          // 4列目の非可動時間を求める
          await handleNotifier.getNotOperatedStoppageFourthColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fourthColumn,
              item: '非可動時間');
          // 5列目の非可動時間を求める
          await handleNotifier.getNotOperatedStoppageFifthColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fifthColumn,
              item: '非可動時間');

          // 1列目の計画停止時間を求める
          await handleNotifier.getPlannedOutageFirstColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.firstColumn,
              item: '計画停止');
          // 2列目の計画停止時間を求める
          await handleNotifier.getPlannedOutageSecondColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.secondColumn,
              item: '計画停止');
          // 3列目の計画停止時間を求める
          await handleNotifier.getPlannedOutageThirdColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.thirdColumn,
              item: '計画停止');
          // 4列目の計画停止時間を求める
          await handleNotifier.getPlannedOutageFourthColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fourthColumn,
              item: '計画停止');
          // 5列目の計画停止時間を求める
          await handleNotifier.getPlannedOutageFifthColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fifthColumn,
              item: '計画停止');
          // 1列目の頻発停止時間を求める
          await handleNotifier.getFrequentStoppageFirstColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.firstColumn,
              item: '頻発停止');
          // 2列目の頻発停止時間を求める
          await handleNotifier.getFrequentStoppageSecondColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.secondColumn,
              item: '頻発停止');
          // 3列目の頻発停止時間を求める
          await handleNotifier.getFrequentStoppageThirdColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.thirdColumn,
              item: '頻発停止');
          // 4列目の頻発停止時間を求める
          await handleNotifier.getFrequentStoppageFourthColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fourthColumn,
              item: '頻発停止');
          // 5列目の頻発停止時間を求める
          await handleNotifier.getFrequentStoppageFifthColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fifthColumn,
              item: '頻発停止');
          // 1列目の刃具交換時間を求める
          await handleNotifier.getToolChangeStoppageFirstColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.firstColumn,
              item: '刃具交換');
          // 2列目の刃具交換時間を求める
          await handleNotifier.getToolChangeStoppageSecondColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.secondColumn,
              item: '刃具交換');
          // 3列目の刃具交換時間を求める
          await handleNotifier.getToolChangeStoppageThirdColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.thirdColumn,
              item: '刃具交換');
          // 4列目の刃具交換時間を求める
          await handleNotifier.getToolChangeStoppageFourthColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fourthColumn,
              item: '刃具交換');
          // 5列目の刃具交換時間を求める
          await handleNotifier.getToolChangeStoppageFifthColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fifthColumn,
              item: '刃具交換');
          // 1列目の工程外不良をカウント
          await ngNotifier.getNgFirstColumnTotalCount(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.firstColumn,
              process: '工程外不良');
          // 2列目の工程外不良をカウント
          await ngNotifier.getNgSecondColumnTotalCount(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.secondColumn,
              process: '工程外不良');
          // 3列目の工程外不良をカウント
          await ngNotifier.getNgThirdColumnTotalCount(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.thirdColumn,
              process: '工程外不良');
          // 4列目の工程外不良をカウント
          await ngNotifier.getNgFourthColumnTotalCount(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fourthColumn,
              process: '工程外不良');
          // 5列目の工程外不良をカウント
          await ngNotifier.getNgFifthColumnTotalCount(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fifthColumn,
              process: '工程外不良');
          // 1列目の品質対応時間時間を求める
          await handleNotifier.getQualityResponseTimeFirstColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.firstColumn,
              item: '品質対応');
          // 2列目の品質対応時間時間を求める
          await handleNotifier.getQualityResponseTimeSecondColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.secondColumn,
              item: '品質対応');
          // 3列目の品質対応時間時間を求める
          await handleNotifier.getQualityResponseTimeThirdColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.thirdColumn,
              item: '品質対応');
          // 4列目の品質対応時間時間を求める
          await handleNotifier.getQualityResponseTimeFourthColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fourthColumn,
              item: '品質対応');
          // 5列目の品質対応時間時間を求める
          await handleNotifier.getQualityResponseTimeFifthColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fifthColumn,
              item: '品質対応');
          // 1列目の自主点検時間を求める
          await handleNotifier.getPmTimeFirstColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.firstColumn,
              item: '自主点検・修理');
          // 2列目の自主点検時間を求める
          await handleNotifier.getPmTimeSecondColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.secondColumn,
              item: '自主点検・修理');
          // 3列目の自主点検時間を求める
          await handleNotifier.getPmTimeThirdColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.thirdColumn,
              item: '自主点検・修理');
          // 4列目の自主点検時間を求める
          await handleNotifier.getPmTimeFourthColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fourthColumn,
              item: '自主点検・修理');
          // 5列目の自主点検時間を求める
          await handleNotifier.getPmTimeFifthColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fifthColumn,
              item: '自主点検・修理');
          // 1列目の保全修理時間を求める
          await handleNotifier.getMaintenanceRepairStoppageFirstColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.firstColumn,
              item: '保全修理');
          // 2列目の保全修理時間を求める
          await handleNotifier.getMaintenanceRepairStoppageSecondColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.secondColumn,
              item: '保全修理');
          // 3列目の保全修理時間を求める
          await handleNotifier.getMaintenanceRepairStoppageThirdColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.thirdColumn,
              item: '保全修理');
          // 4列目の保全修理時間を求める
          await handleNotifier.getMaintenanceRepairStoppageFourthColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fourthColumn,
              item: '保全修理');
          // 5列目の保全修理時間を求める
          await handleNotifier.getMaintenanceRepairStoppageFifthColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fifthColumn,
              item: '保全修理');
          // 1列目の待ち時間を求める
          await handleNotifier.getWaitStoppageFirstColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.firstColumn,
              item: '待ち');
          // 2列目の待ち時間を求める
          await handleNotifier.getWaitStoppageSecondColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.secondColumn,
              item: '待ち');
          // 3列目の待ち時間を求める
          await handleNotifier.getWaitStoppageThirdColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.thirdColumn,
              item: '待ち');
          // 4列目の待ち時間を求める
          await handleNotifier.getWaitStoppageFourthColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fourthColumn,
              item: '待ち');
          // 5列目の待ち時間を求める
          await handleNotifier.getWaitStoppageFifthColumnData(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fifthColumn,
              item: '待ち');
          // 1列目のT・Pをカウント
          await ngNotifier.getNgFirstColumnTotalTpCount(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.firstColumn,
              process: 'T・P');
          // 2列目のT・Pをカウント
          await ngNotifier.getNgSecondColumnTotalTpCount(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.secondColumn,
              process: 'T・P');
          // 3列目のT・Pをカウント
          await ngNotifier.getNgThirdColumnTotalTpCount(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.thirdColumn,
              process: 'T・P');
          // 4列目のT・Pをカウント
          await ngNotifier.getNgFourthColumnTotalTpCount(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fourthColumn,
              process: 'T・P');
          // 5列目のT・Pをカウント
          await ngNotifier.getNgFifthColumnTotalTpCount(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fifthColumn,
              process: 'T・P');
          // 1列目の工程内不良をカウント
          await ngNotifier.getNgFirstColumnTotalInProcessCount(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.firstColumn,
              process: '工程内不良');
          // 2列目の工程内不良をカウント
          await ngNotifier.getNgSecondColumnTotalInProcessCount(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.secondColumn,
              process: '工程内不良');
          // 3列目の工程内不良をカウント
          await ngNotifier.getNgThirdColumnTotalInProcessCount(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.thirdColumn,
              process: '工程内不良');
          // 4列目の工程内不良をカウント
          await ngNotifier.getNgFourthColumnTotalInProcessCount(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fourthColumn,
              process: '工程内不良');
          // 5列目の工程外不良をカウント
          await ngNotifier.getNgFifthColumnTotalInProcessCount(
              section: sectionData,
              part: partData,
              date:
                  '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
              amPm: reportData.amOrPmSelectedValue,
              shift: reportData.shiftSelectedValue,
              cellAndModel: partDataProvider.fifthColumn,
              process: '工程内不良');
          await reportNotifier.getFactoryTime(section: sectionData, part: partData,
            date: '${reportData.selectedDate.year}-${reportData.selectedDate.month}-${reportData.selectedDate.day}',
            shift: reportData.shiftSelectedValue, amPm: reportData.amOrPmSelectedValue,);
        },
        widthRate: 0.12,
        color: Colors.pink,
        text: '情報取得',
        heightRate: 0.035,
        icon: const Icon(Icons.new_label_rounded));
  }
}
