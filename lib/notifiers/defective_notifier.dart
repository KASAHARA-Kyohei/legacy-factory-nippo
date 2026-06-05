import 'package:aggregate/importer.dart';
import 'package:aggregate/models/defective_model.dart';

final defectiveProvider =
    StateNotifierProvider<DefectiveNotifier, DefectiveData>(
        (ref) => DefectiveNotifier());

class DefectiveNotifier extends StateNotifier<DefectiveData> {
  DefectiveNotifier()
      : super(const DefectiveData(
            detail: '',
            checkOrMachine: '未選択',
            factoryProcess: '未選択',
            defects: 0,
            remarks: ''));

  Future<void> checkOrMachineChange({required String value}) async {
    state = state.copyWith(checkOrMachine: value);
  }

  Future<void> factoryProcessChange({required String value}) async {
    state = state.copyWith(factoryProcess: value);
  }
}
