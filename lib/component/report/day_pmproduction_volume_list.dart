import '../../constant/int.dart';
import '../../importer.dart';
import '../base_text.dart';
import '../list_line.dart';

class DayPmProductionVolumeList extends StatelessWidget {
  const DayPmProductionVolumeList(
      this.partData, this.sectionData, this.ctData, this.utilizationData,
      {Key? key})
      : super(key: key);
  final String partData;
  final String sectionData;
  final String ctData;
  final String utilizationData;
  // 以下からコンピューテッドプロパティで定義してまとめる　キャッシュが自動でクリアされる　画面挙動注意する
  int get firstPmProductionVolume =>
      (firstPmHelloTime / double.parse(ctData) * double.parse(utilizationData))
          .round();
  int get secondPmProductionVolume =>
      (secondPmHelloTime / double.parse(ctData) * double.parse(utilizationData))
          .round();
  int get thirdPmProductionVolume =>
      (thirdPmHelloTime / double.parse(ctData) * double.parse(utilizationData))
          .round();
  int get fourthPmProductionVolume =>
      (fourthPmHelloTime / double.parse(ctData) * double.parse(utilizationData))
          .round();
  // 残業からの時間算出
  int get firstOverPmProductionVolume =>
      (firstPmOvertime / double.parse(ctData) * double.parse(utilizationData))
          .round();
  int get secondOverPmProductionVolume =>
      (secondPmOvertime / double.parse(ctData) * double.parse(utilizationData))
          .round();
  int get thirdOverPmProductionVolume =>
      (thirdPmOvertime / double.parse(ctData) * double.parse(utilizationData))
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
        borderRadius: const BorderRadius.horizontal(right: Radius.circular(10)),
      ),
      child: Column(
        children: [
          const BaseText(
            text: '夜 目標台数',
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
                Text('$firstPmProductionVolume台'),
                const NumberLine(),
                Text('$firstPmProductionVolume台'),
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
                Text('$secondPmProductionVolume台'),
                const NumberLine(),
                Text('${firstPmProductionVolume + secondPmProductionVolume}台'),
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
                Text('$thirdPmProductionVolume台'),
                const NumberLine(),
                Text(
                    '${firstPmProductionVolume + secondPmProductionVolume + thirdPmProductionVolume}台'),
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
                Text('$fourthPmProductionVolume台'),
                const NumberLine(),
                Text(
                    '${firstPmProductionVolume + secondPmProductionVolume + thirdPmProductionVolume + fourthPmProductionVolume}台'),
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
                Text('$firstOverPmProductionVolume台'),
                const NumberLine(),
                Text(
                    '${firstPmProductionVolume + secondPmProductionVolume + thirdPmProductionVolume + fourthPmProductionVolume + firstOverPmProductionVolume}台'),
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
                Text('$secondOverPmProductionVolume台'),
                const NumberLine(),
                Text(
                    '${firstPmProductionVolume + secondPmProductionVolume + thirdPmProductionVolume + fourthPmProductionVolume + firstOverPmProductionVolume + secondOverPmProductionVolume}台'),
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
                Text('$thirdOverPmProductionVolume台'),
                const NumberLine(),
                Text(
                    '${firstPmProductionVolume + secondPmProductionVolume + thirdPmProductionVolume + fourthPmProductionVolume + firstOverPmProductionVolume + secondOverPmProductionVolume + thirdOverPmProductionVolume}台'),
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
