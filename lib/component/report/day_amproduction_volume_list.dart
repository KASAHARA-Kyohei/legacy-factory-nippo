import '../../constant/int.dart';
import '../../importer.dart';
import '../base_text.dart';
import '../list_line.dart';

class DayAmProductionVolumeList extends StatelessWidget {
  const DayAmProductionVolumeList(
      this.partData, this.sectionData, this.ctData, this.utilizationData,
      {Key? key})
      : super(key: key);
  final String partData;
  final String sectionData;
  final String ctData;
  final String utilizationData;
  // 以下からコンピューテッドプロパティで定義してまとめる　キャッシュが自動でクリアされる　画面挙動注意する
  int get firstAmProductionVolume =>
      (firstAmHelloTime / double.parse(ctData) * double.parse(utilizationData))
          .round();
  int get secondAmProductionVolume =>
      (secondAmHelloTime / double.parse(ctData) * double.parse(utilizationData))
          .round();
  int get thirdAmProductionVolume =>
      (thirdAmHelloTime / double.parse(ctData) * double.parse(utilizationData))
          .round();
  int get fourthAmProductionVolume =>
      (fourthAmHelloTime / double.parse(ctData) * double.parse(utilizationData))
          .round();
  // 残業からの時間算出
  int get firstOverAmProductionVolume =>
      (firstAmOvertime / double.parse(ctData) * double.parse(utilizationData))
          .round();
  int get secondOverAmProductionVolume =>
      (secondAmOvertime / double.parse(ctData) * double.parse(utilizationData))
          .round();
  int get thirdOverAmProductionVolume =>
      (thirdAmOvertime / double.parse(ctData) * double.parse(utilizationData))
          .round();
  @override
  Widget build(BuildContext context) {
    final deviceHeight = MediaQuery.of(context).size.height;
    final deviceWidth = MediaQuery.of(context).size.width;
    return Container(
      height: deviceHeight * 0.67,
      width: deviceWidth * 0.08,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black45),
        borderRadius: const BorderRadius.horizontal(left: Radius.circular(10)),
      ),
      child: Column(
        children: [
          const BaseText(
            text: '昼 目標台数',
            size: 12,
          ),
          const TimeLine(),
          SizedBox(
            height: deviceHeight * 0.08,
            child: Column(
              children: [
                const BaseText(
                  text: '時間内',
                  size: 12,
                ),
                Text('$firstAmProductionVolume台'),
                const NumberLine(),
                Text('$firstAmProductionVolume台'),
                const BaseText(
                  text: '累計',
                  size: 12,
                ),
              ],
            ),
          ),

          const TimeLine(),
          // 休憩
          SizedBox(
            height: deviceHeight * 0.079,
            child: Column(
              children: [
                const BaseText(
                  text: '時間内',
                  size: 12,
                ),
                Text('$secondAmProductionVolume台'),
                const NumberLine(),
                Text('${firstAmProductionVolume + secondAmProductionVolume}台'),
                const BaseText(
                  text: '累計',
                  size: 12,
                ),
              ],
            ),
          ),

          const TimeLine(),
          // 休憩
          SizedBox(
            height: deviceHeight * 0.079,
            child: Column(
              children: [
                const BaseText(
                  text: '時間内',
                  size: 12,
                ),
                Text('$thirdAmProductionVolume台'),
                const NumberLine(),
                Text(
                    '${firstAmProductionVolume + secondAmProductionVolume + thirdAmProductionVolume}台'),
                const BaseText(
                  text: '累計',
                  size: 12,
                ),
              ],
            ),
          ),

          const TimeLine(),
          // 休憩
          SizedBox(
            height: deviceHeight * 0.079,
            child: Column(
              children: [
                const BaseText(
                  text: '時間内',
                  size: 12,
                ),
                Text('$fourthAmProductionVolume台'),
                const NumberLine(),
                Text(
                    '${firstAmProductionVolume + secondAmProductionVolume + thirdAmProductionVolume + fourthAmProductionVolume}台'),
                const BaseText(
                  text: '累計',
                  size: 12,
                ),
              ],
            ),
          ),

          const TimeLine(),
          // 休憩
          SizedBox(
            height: deviceHeight * 0.079,
            child: Column(
              children: [
                const BaseText(
                  text: '時間内',
                  size: 12,
                ),
                Text('$firstOverAmProductionVolume台'),
                const NumberLine(),
                Text(
                    '${firstAmProductionVolume + secondAmProductionVolume + thirdAmProductionVolume + fourthAmProductionVolume + firstOverAmProductionVolume}台'),
                const BaseText(
                  text: '累計',
                  size: 12,
                ),
              ],
            ),
          ),

          const TimeLine(),
          // 休憩
          SizedBox(
            height: deviceHeight * 0.08,
            child: Column(
              children: [
                const BaseText(
                  text: '時間内',
                  size: 12,
                ),
                Text('$secondOverAmProductionVolume台'),
                const NumberLine(),
                Text(
                    '${firstAmProductionVolume + secondAmProductionVolume + thirdAmProductionVolume + fourthAmProductionVolume + firstOverAmProductionVolume + secondOverAmProductionVolume}台'),
                const BaseText(
                  text: '累計',
                  size: 12,
                ),
              ],
            ),
          ),

          const TimeLine(),
          // 休憩
          SizedBox(
            height: deviceHeight * 0.08,
            child: Column(
              children: [
                const BaseText(
                  text: '時間内',
                  size: 12,
                ),
                Text('$thirdOverAmProductionVolume台'),
                const NumberLine(),
                Text(
                    '${firstAmProductionVolume + secondAmProductionVolume + thirdAmProductionVolume + fourthAmProductionVolume + firstOverAmProductionVolume + secondOverAmProductionVolume + thirdOverAmProductionVolume}台'),
                const BaseText(
                  text: '累計',
                  size: 12,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
