// 日報入力画面　累計加工数表２列目
import 'package:aggregate/component/base_number_text_field.dart';
import 'package:aggregate/component/list_line.dart';
import 'package:aggregate/notifiers/cumulative_production_notifier.dart';

import '../../importer.dart';
import '../../notifiers/part_notifier.dart';

class CumulativeProductionCount5 extends ConsumerWidget {
  const CumulativeProductionCount5(
      this.partData, this.sectionData, this.ctData, this.utilizationData,
      {Key? key})
      : super(key: key);
  final String partData;
  final String sectionData;
  final String ctData;
  final String utilizationData;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cumulativeData = ref.watch(cumulativeProvider);
    final partData = ref.watch(partProvider);
    return Container(
      height: MediaQuery.of(context).size.height * 0.67,
      width: MediaQuery.of(context).size.width * 0.045,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black45),
        borderRadius: const BorderRadius.horizontal(right: Radius.circular(10))
      ),
      child: Column(
        children: [
         Container(
           alignment: Alignment.center,
             height: 39,
             child: Text(partData.fifthColumn)),
          const TimeLine(),
          BaseNumberTextField(
              keybordType: TextInputType.number,
              controller: cumulativeData.firstController5,
              color: Colors.white,
              borderColor: Colors.white,
              widthRate: 0.05,
              heightRate: 0.053),
          const TimeLine(),
          BaseNumberTextField(
              keybordType: TextInputType.number,
              controller: cumulativeData.secondController5,
              color: Colors.white,
              borderColor: Colors.white,
              widthRate: 0.05,
              heightRate: 0.067),
          const TimeLine(),
          BaseNumberTextField(
              keybordType: TextInputType.number,
              controller: cumulativeData.thirdController5,
              color: Colors.white,
              borderColor: Colors.white,
              widthRate: 0.05,
              heightRate: 0.067),
          const TimeLine(),
          BaseNumberTextField(
              keybordType: TextInputType.number,
              controller: cumulativeData.fourthController5,
              color: Colors.white,
              borderColor: Colors.white,
              widthRate: 0.05,
              heightRate: 0.066),
          const TimeLine(),
          BaseNumberTextField(
              keybordType: TextInputType.number,
              controller: cumulativeData.firstOverController5,
              color: Colors.white,
              borderColor: Colors.white,
              widthRate: 0.05,
              heightRate: 0.067),
          const TimeLine(),
          BaseNumberTextField(
              keybordType: TextInputType.number,
              controller: cumulativeData.secondOverController5,
              color: Colors.white,
              borderColor: Colors.white,
              widthRate: 0.05,
              heightRate: 0.067),
          const TimeLine(),
          BaseNumberTextField(
              keybordType: TextInputType.number,
              controller: cumulativeData.thirdOverController5,
              color: Colors.white,
              borderColor: Colors.white,
              widthRate: 0.05,
              heightRate: 0.05),
          // 休憩
        ],
      ),
    );
  }
}
