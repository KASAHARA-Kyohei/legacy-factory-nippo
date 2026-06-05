import '../importer.dart';

class DataViewContainer extends StatelessWidget {
  const DataViewContainer({Key? key, required this.text, required this.width})
      : super(key: key);
  final double width;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: 50,
      width: width,
      decoration: BoxDecoration(border: Border.all(color: Colors.black45)),
      child: Text(text, style: TextStyle(fontSize: 12),),
    );
  }
}
