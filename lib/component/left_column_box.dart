
import '../importer.dart';
import 'graph_border.dart';

class LeftColumnBox extends StatelessWidget {
  const LeftColumnBox({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            GraphBorderText(text: ''),
            GraphBorderStepColumn(text: '総数', step: 3,),
            GraphBorderStepColumn(text: '良品数', step: 6,),
            GraphBorderStepColumn(text: 'NG数', step: 3,),
          ],
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            GraphBorderText(text: '月日',),
            // GraphBorder(text: '総数',),
            GraphBorderText(text: '昼',),
            GraphBorderText(text: '夜',),
            GraphBorderText(text: '合計',),
            // GraphBorder(text: '良品数',),
            GraphBorderText(text: '昼',),
            GraphBorderText(text: '夜',),
            GraphBorderText(text: '合計',),
            GraphBorderText(text: '累計',),
            GraphBorderText(text: '目標',),
            GraphBorderText(text: '差',),
            // GraphBorder(text: 'NG数',),
            GraphBorderText(text: '昼',),
            GraphBorderText(text: '夜',),
            GraphBorderText(text: '合計',),
          ],
        ),
      ],
    );
  }
}