import 'package:aggregate/importer.dart';

@immutable
class DropdownData {
  const DropdownData(
      {required this.handleList,
      required this.machineList,
      required this.selectedHandle,
      required this.selectedMachine});

  final List<String> handleList;
  final List<String> machineList;
  final String selectedHandle;
  final String selectedMachine;

  DropdownData copyWith(
      {List<String>? handleList,
      List<String>? machineList,
      String? selectedHandle,
      String? selectedMachine}) {
    return DropdownData(
        handleList: handleList ?? this.handleList,
        machineList: machineList ?? this.machineList,
        selectedHandle: selectedHandle ?? this.selectedHandle,
        selectedMachine: selectedMachine ?? this.selectedMachine);
  }
}
