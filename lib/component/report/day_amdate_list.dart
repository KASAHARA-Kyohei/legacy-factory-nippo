import 'package:aggregate/component/list_line.dart';
import 'package:aggregate/constant/int.dart';

import '../../importer.dart';

class DayAmDateList extends StatelessWidget {
  const DayAmDateList(this.sectionData, this.partData, {Key? key})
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
        borderRadius: const BorderRadius.horizontal(left: Radius.circular(10)),
      ),
      child: Column(
        children: [
          const Text('昼 時間'),
          const TimeLine(),
          SizedBox(
            height: deviceHeight * 0.078,
            child: Column(
              children: const [
                Text('8:20'),
                Text('$firstAmHelloTime分'),
                NumberLine(),
                Text('$firstAmHelloTime分'),
                Text('10:05'),
              ],
            ),
          ),
          const TimeLine(),
          // 休憩
          SizedBox(
            height: deviceHeight * 0.078,
            child: Column(
              children: const [
                Text('10:15'),
                Text('$secondAmHelloTime分'),
                NumberLine(),
                Text('${firstAmHelloTime + secondAmHelloTime}分'),
                Text('12:00'),
              ],
            ),
          ),

          const TimeLine(),
          // 休憩
          SizedBox(
            height: deviceHeight * 0.078,
            child: Column(
              children: const [
                Text('13:15'),
                Text('$thirdAmHelloTime分'),
                NumberLine(),
                Text(
                    '${firstAmHelloTime + secondAmHelloTime + thirdAmHelloTime}分'),
                Text('15:00'),
              ],
            ),
          ),

          const TimeLine(),
          // 休憩
          SizedBox(
            height: deviceHeight * 0.078,
            child: Column(
              children: const [
                Text('15:10'),
                Text('$fourthAmHelloTime分'),
                NumberLine(),
                Text(
                    '${firstAmHelloTime + secondAmHelloTime + thirdAmHelloTime + fourthAmHelloTime}分'),
                Text('17:10'),
              ],
            ),
          ),

          const TimeLine(),
          // 休憩
          SizedBox(
            height: deviceHeight * 0.078,
            child: Column(
              children: const [
                Text('17:20'),
                Text('$firstAmOvertime分'),
                NumberLine(),
                Text(
                    '${firstAmHelloTime + secondAmHelloTime + thirdAmHelloTime + fourthAmHelloTime + firstAmOvertime}分'),
                Text('18:20'),
              ],
            ),
          ),

          const TimeLine(),
          // 休憩
          SizedBox(height: deviceHeight * 0.078,child: Column(children: const [
            Text('18:20'),
            Text('$secondAmOvertime分'),
            NumberLine(),
            Text(
                '${firstAmHelloTime + secondAmHelloTime + thirdAmHelloTime + fourthAmHelloTime + firstAmOvertime + secondAmOvertime}分'),
            Text('19:20'),
          ],),),

          const TimeLine(),
          // 休憩
          SizedBox(height: deviceHeight * 0.08, child: Column(children: const [
            Text('19:20'),
            Text('$secondAmOvertime分'),
            NumberLine(),
            Text(
                '${firstAmHelloTime + secondAmHelloTime + thirdAmHelloTime + fourthAmHelloTime + firstAmOvertime + secondAmOvertime + thirdAmOvertime}分'),
            Text('20:20'),
          ],),),

        ],
      ),
    );
  }
}
