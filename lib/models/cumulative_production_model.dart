import 'package:aggregate/importer.dart';

@immutable
class CumulativeProductionData {
  const CumulativeProductionData({
    required this.firstController,
    required this.secondController,
    required this.thirdController,
    required this.fourthController,
    required this.firstOverController,
    required this.secondOverController,
    required this.thirdOverController,
    required this.firstController2,
    required this.secondController2,
    required this.thirdController2,
    required this.fourthController2,
    required this.firstOverController2,
    required this.secondOverController2,
    required this.thirdOverController2,
    required this.firstController3,
    required this.secondController3,
    required this.thirdController3,
    required this.fourthController3,
    required this.firstOverController3,
    required this.secondOverController3,
    required this.thirdOverController3,
    required this.firstController4,
    required this.secondController4,
    required this.thirdController4,
    required this.fourthController4,
    required this.firstOverController4,
    required this.secondOverController4,
    required this.thirdOverController4,
    required this.firstController5,
    required this.secondController5,
    required this.thirdController5,
    required this.fourthController5,
    required this.firstOverController5,
    required this.secondOverController5,
    required this.thirdOverController5,
    required this.first,
    required this.second,
    required this.third,
    required this.fourth,
    required this.firstOver,
    required this.secondOver,
    required this.thirdOver,
    required this.first2,
    required this.second2,
    required this.third2,
    required this.fourth2,
    required this.firstOver2,
    required this.secondOver2,
    required this.thirdOver2,
    required this.first3,
    required this.second3,
    required this.third3,
    required this.fourth3,
    required this.firstOver3,
    required this.secondOver3,
    required this.thirdOver3,
    required this.first4,
    required this.second4,
    required this.third4,
    required this.fourth4,
    required this.firstOver4,
    required this.secondOver4,
    required this.thirdOver4,
    required this.first5,
    required this.second5,
    required this.third5,
    required this.fourth5,
    required this.firstOver5,
    required this.secondOver5,
    required this.thirdOver5,
  });
  final TextEditingController firstController;
  final TextEditingController secondController;
  final TextEditingController thirdController;
  final TextEditingController fourthController;
  final TextEditingController firstOverController;
  final TextEditingController secondOverController;
  final TextEditingController thirdOverController;

  final TextEditingController firstController2;
  final TextEditingController secondController2;
  final TextEditingController thirdController2;
  final TextEditingController fourthController2;
  final TextEditingController firstOverController2;
  final TextEditingController secondOverController2;
  final TextEditingController thirdOverController2;

  final TextEditingController firstController3;
  final TextEditingController secondController3;
  final TextEditingController thirdController3;
  final TextEditingController fourthController3;
  final TextEditingController firstOverController3;
  final TextEditingController secondOverController3;
  final TextEditingController thirdOverController3;

  final TextEditingController firstController4;
  final TextEditingController secondController4;
  final TextEditingController thirdController4;
  final TextEditingController fourthController4;
  final TextEditingController firstOverController4;
  final TextEditingController secondOverController4;
  final TextEditingController thirdOverController4;

  final TextEditingController firstController5;
  final TextEditingController secondController5;
  final TextEditingController thirdController5;
  final TextEditingController fourthController5;
  final TextEditingController firstOverController5;
  final TextEditingController secondOverController5;
  final TextEditingController thirdOverController5;

  final String first;
  final String second;
  final String third;
  final String fourth;
  final String firstOver;
  final String secondOver;
  final String thirdOver;

  final String first2;
  final String second2;
  final String third2;
  final String fourth2;
  final String firstOver2;
  final String secondOver2;
  final String thirdOver2;

  final String first3;
  final String second3;
  final String third3;
  final String fourth3;
  final String firstOver3;
  final String secondOver3;
  final String thirdOver3;

  final String first4;
  final String second4;
  final String third4;
  final String fourth4;
  final String firstOver4;
  final String secondOver4;
  final String thirdOver4;

  final String first5;
  final String second5;
  final String third5;
  final String fourth5;
  final String firstOver5;
  final String secondOver5;
  final String thirdOver5;
  CumulativeProductionData copyWith({
    TextEditingController? firstController,
    TextEditingController? secondController,
    TextEditingController? thirdController,
    TextEditingController? fourthController,
    TextEditingController? firstOverController,
    TextEditingController? secondOverController,
    TextEditingController? thirdOverController,
    TextEditingController? firstController2,
    TextEditingController? secondController2,
    TextEditingController? thirdController2,
    TextEditingController? fourthController2,
    TextEditingController? firstOverController2,
    TextEditingController? secondOverController2,
    TextEditingController? thirdOverController2,
    TextEditingController? firstController3,
    TextEditingController? secondController3,
    TextEditingController? thirdController3,
    TextEditingController? fourthController3,
    TextEditingController? firstOverController3,
    TextEditingController? secondOverController3,
    TextEditingController? thirdOverController3,
    TextEditingController? firstController4,
    TextEditingController? secondController4,
    TextEditingController? thirdController4,
    TextEditingController? fourthController4,
    TextEditingController? firstOverController4,
    TextEditingController? secondOverController4,
    TextEditingController? thirdOverController4,
    TextEditingController? firstController5,
    TextEditingController? secondController5,
    TextEditingController? thirdController5,
    TextEditingController? fourthController5,
    TextEditingController? firstOverController5,
    TextEditingController? secondOverController5,
    TextEditingController? thirdOverController5,
    final String? first,
    final String? second,
    final String? third,
    final String? fourth,
    final String? firstOver,
    final String? secondOver,
    final String? thirdOver,
    final String? first2,
    final String? second2,
    final String? third2,
    final String? fourth2,
    final String? firstOver2,
    final String? secondOver2,
    final String? thirdOver2,
    final String? first3,
    final String? second3,
    final String? third3,
    final String? fourth3,
    final String? firstOver3,
    final String? secondOver3,
    final String? thirdOver3,
    final String? first4,
    final String? second4,
    final String? third4,
    final String? fourth4,
    final String? firstOver4,
    final String? secondOver4,
    final String? thirdOver4,
    final String? first5,
    final String? second5,
    final String? third5,
    final String? fourth5,
    final String? firstOver5,
    final String? secondOver5,
    final String? thirdOver5,
  }) {
    return CumulativeProductionData(
      firstController: firstController ?? this.firstController,
      secondController: secondController ?? this.secondController,
      thirdController: thirdController ?? this.thirdController,
      fourthController: fourthController ?? this.fourthController,
      firstOverController: firstOverController ?? this.firstOverController,
      secondOverController: secondOverController ?? this.secondOverController,
      thirdOverController: thirdOverController ?? this.thirdOverController,
      firstController2: firstController2 ?? this.firstController2,
      secondController2: secondController2 ?? this.secondController2,
      thirdController2: thirdController2 ?? this.thirdController2,
      fourthController2: fourthController2 ?? this.fourthController2,
      firstOverController2: firstOverController2 ?? this.firstOverController2,
      secondOverController2:
          secondOverController2 ?? this.secondOverController2,
      thirdOverController2: thirdOverController2 ?? this.thirdOverController2,
      firstController3: firstController3 ?? this.firstController3,
      secondController3: secondController3 ?? this.secondController3,
      thirdController3: thirdController3 ?? this.thirdController3,
      fourthController3: fourthController3 ?? this.fourthController3,
      firstOverController3: firstOverController3 ?? this.firstOverController3,
      secondOverController3:
          secondOverController3 ?? this.secondOverController3,
      thirdOverController3: thirdOverController3 ?? this.thirdOverController3,
      firstController4: firstController4 ?? this.firstController4,
      secondController4: secondController4 ?? this.secondController4,
      thirdController4: thirdController4 ?? this.thirdController4,
      fourthController4: fourthController4 ?? this.fourthController4,
      firstOverController4: firstOverController4 ?? this.firstOverController4,
      secondOverController4:
          secondOverController4 ?? this.secondOverController4,
      thirdOverController4: thirdOverController4 ?? this.thirdOverController4,
      firstController5: firstController5 ?? this.firstController5,
      secondController5: secondController5 ?? this.secondController5,
      thirdController5: thirdController5 ?? this.thirdController5,
      fourthController5: fourthController5 ?? this.fourthController5,
      firstOverController5: firstOverController5 ?? this.firstOverController5,
      secondOverController5:
          secondOverController5 ?? this.secondOverController5,
      thirdOverController5: thirdOverController5 ?? this.thirdOverController5,
      first: first ?? this.first,
      second: second ?? this.second,
      third: third ?? this.third,
      fourth: fourth ?? this.fourth,
      firstOver: firstOver ?? this.firstOver,
      secondOver: secondOver ?? this.secondOver,
      thirdOver: thirdOver ?? this.thirdOver,
      first2: first2 ?? this.first2,
      second2: second2 ?? this.second2,
      third2: third2 ?? this.third2,
      fourth2: fourth2 ?? this.fourth2,
      firstOver2: firstOver2 ?? this.firstOver2,
      secondOver2: secondOver2 ?? this.secondOver2,
      thirdOver2: thirdOver2 ?? this.thirdOver2,
      first3: first3 ?? this.first3,
      second3: second3 ?? this.second3,
      third3: third3 ?? this.third3,
      fourth3: fourth3 ?? this.fourth3,
      firstOver3: firstOver3 ?? this.firstOver3,
      secondOver3: secondOver3 ?? this.secondOver3,
      thirdOver3: thirdOver3 ?? this.thirdOver3,
      first4: first4 ?? this.first4,
      second4: second4 ?? this.second4,
      third4: third4 ?? this.third4,
      fourth4: fourth4 ?? this.fourth4,
      firstOver4: firstOver4 ?? this.firstOver4,
      secondOver4: secondOver4 ?? this.secondOver4,
      thirdOver4: thirdOver4 ?? this.thirdOver4,
      first5: first5 ?? this.first5,
      second5: second5 ?? this.second5,
      third5: third5 ?? this.third5,
      fourth5: fourth5 ?? this.fourth5,
      firstOver5: firstOver5 ?? this.firstOver5,
      secondOver5: secondOver5 ?? this.secondOver5,
      thirdOver5: thirdOver5 ?? this.thirdOver5,
    );
  }
}
