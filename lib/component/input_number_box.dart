import 'package:aggregate/component/graph_border.dart';
import '../importer.dart';

class InputNumberBox extends StatelessWidget {
  const InputNumberBox(this.month, {
    super.key,
  });
  final String month;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // 日付リスト
        // for (int i = 0; i < tableModel.monthList.length; i++ ) ...{
        //   GraphBorder(text: tableModel.monthList[i].toString().substring(5,10)),
          GraphBorderText(text: month),
          GraphBorderText(text: ''),
          GraphBorderText(text: ''),
          GraphBorderText(text: ''),
          GraphBorderText(text: ''),
          GraphBorderText(text: ''),
          GraphBorderText(text: ''),
          GraphBorderText(text: ''),
          GraphBorderText(text: ''),
          GraphBorderText(text: ''),
          GraphBorderText(text: ''),
          GraphBorderText(text: ''),
          GraphBorderText(text: ''),
        // }

        // GraphBorder(text: ''),
        // GraphBorder(text: ''),
      ],
    );
  }
}