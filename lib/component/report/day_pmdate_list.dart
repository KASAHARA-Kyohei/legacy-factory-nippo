import 'package:aggregate/component/list_line.dart';
import 'package:aggregate/constant/int.dart';

import '../../importer.dart';

class DayPmDateList extends StatelessWidget {
  const DayPmDateList(this.sectionData, this.partData, {Key? key})
      : super(key: key);
  final String sectionData;
  final String partData;
  @override
  Widget build(BuildContext context) {
    final deviceHeight = MediaQuery.of(context).size.height;
    return Container(
      height: deviceHeight * 0.67,
      width: MediaQuery.of(context).size.width * 0.06,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black45),
        borderRadius: const BorderRadius.horizontal(right: Radius.circular(10)),
      ),
      child: Column(
        children: [
          const Text('夜 時間'),
          const TimeLine(),
          SizedBox(
            height: deviceHeight * 0.078,
            child: Column(children: const [
              Text('20:35'),
              Text('$firstPmHelloTime分'),
              NumberLine(),
              Text('$firstPmHelloTime分'),
              Text('22:30'),
            ],),
          ),

          const TimeLine(),
          // 休憩
          SizedBox(
            height: deviceHeight * 0.078,
            child: Column(children: const [
              Text('22:40'),
              Text('$secondPmHelloTime分'),
              NumberLine(),
              Text('${firstPmHelloTime + secondPmHelloTime}分'),
              Text('0:30'),
            ],),
          ),

          const TimeLine(),
          // 休憩
          SizedBox(
            height: deviceHeight * 0.078,
            child: Column(children: const [
              Text('1:30'),
              Text('$thirdPmHelloTime分'),
              NumberLine(),
              Text('${firstPmHelloTime + secondPmHelloTime + thirdPmHelloTime}分'),
              Text('3:00'),
            ],),
          ),

          const TimeLine(),
          // 休憩
          SizedBox(
            height: deviceHeight * 0.078,
            child: Column(children: const [
              Text('3:10'),
              Text('$fourthPmHelloTime分'),
              NumberLine(),
              Text(
                  '${firstPmHelloTime + secondPmHelloTime + thirdPmHelloTime + fourthPmHelloTime}分'),
              Text('4:30'),
            ],),
          ),

          const TimeLine(),
          // 休憩
          SizedBox(
            height: deviceHeight * 0.078,
            child: Column(children: const [
              Text('4:40'),
              Text('$firstPmOvertime分'),
              NumberLine(),
              Text(
                  '${firstPmHelloTime + secondPmHelloTime + thirdPmHelloTime + fourthPmHelloTime + firstPmOvertime}分'),
              Text('5:35'),
            ],),
          ),

          const TimeLine(),
          // 定時
          SizedBox(height: deviceHeight * 0.078, child: Column(children: const [
            Text('5:35'),
            Text('$secondPmOvertime分'),
            NumberLine(),
            Text(
                '${firstPmHelloTime + secondPmHelloTime + thirdPmHelloTime + fourthPmHelloTime + firstPmOvertime + secondPmOvertime}分'),
            Text('6:35'),
          ],),),

          const TimeLine(),
          // 休憩
          SizedBox(height: deviceHeight * 0.08, child: Column(children: const [
            Text('6:35'),
            Text('$secondPmOvertime分'),
            NumberLine(),
            Text(
                '${firstPmHelloTime + secondPmHelloTime + thirdPmHelloTime + fourthPmHelloTime + firstPmOvertime + secondPmOvertime + thirdPmOvertime}分'),
            Text('7:35'),
          ],),),

        ],
      ),
    );
  }
}
