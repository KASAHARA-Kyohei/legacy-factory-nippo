import 'package:aggregate/importer.dart';

@immutable
class DefectiveData {
  const DefectiveData(
      {required this.detail,
      required this.checkOrMachine,
      required this.factoryProcess,
      required this.defects,
      required this.remarks});

  final String detail;
  final String checkOrMachine;
  final String factoryProcess;
  final int defects;
  final String remarks;

  DefectiveData copyWith(
      {String? detail,
      String? checkOrMachine,
      String? factoryProcess,
      int? defects,
      String? remarks}) {
    return DefectiveData(
        detail: detail ?? this.detail,
        checkOrMachine: checkOrMachine ?? this.checkOrMachine,
        factoryProcess: factoryProcess ?? this.factoryProcess,
        defects: defects ?? this.defects,
        remarks: remarks ?? this.remarks);
  }
}
