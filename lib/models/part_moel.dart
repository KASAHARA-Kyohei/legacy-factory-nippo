import 'package:aggregate/importer.dart';

@immutable
class PartData {
  const PartData({
    required this.partList,
    required this.firstColumn,
    required this.secondColumn,
    required this.thirdColumn,
    required this.fourthColumn,
    required this.fifthColumn,
    required this.ctData,
    required this.utilizationData,
    required this.sectionList,
    required this.processSelectedValue,
  });
  final List<String> partList;
  final String firstColumn;
  final String secondColumn;
  final String thirdColumn;
  final String fourthColumn;
  final String fifthColumn;
  final List<String> ctData;
  final List<String> utilizationData;
  final List<String> sectionList;
  final String processSelectedValue;

  PartData copyWith({
    List<String>? partList,
    String? firstColumn,
    String? secondColumn,
    String? thirdColumn,
    String? fourthColumn,
    String? fifthColumn,
    List<String>? ctData,
    List<String>? utilizationData,
    List<String>? sectionList,
    String? processSelectedValue,
  }) {
    return PartData(
      partList: partList ?? this.partList,
      firstColumn: firstColumn ?? this.firstColumn,
      secondColumn: secondColumn ?? this.secondColumn,
      thirdColumn: thirdColumn ?? this.thirdColumn,
      fourthColumn: fourthColumn ?? this.fourthColumn,
      fifthColumn: fifthColumn ?? this.fifthColumn,
      ctData: ctData ?? this.ctData,
      utilizationData: utilizationData ?? this.utilizationData,
      sectionList: sectionList ?? this.sectionList,
      processSelectedValue: processSelectedValue ?? this.processSelectedValue,
    );
  }
}
