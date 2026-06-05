import '../importer.dart';

class GraphBorderText extends StatelessWidget {
  const GraphBorderText({
    super.key, required this.text,
  });
  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: 50,
      height: 25,
      decoration: BoxDecoration(
          border: Border.all(color: Colors.black),
          color: Colors.white24
      ),
      child: Text(text),

      // color: Colors.greenAccent,
    );
  }
}
class GraphBorderNumber extends StatelessWidget {
  const GraphBorderNumber({
    super.key, required this.number,
  });
  final int number;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: 45,
      height: 25,
      decoration: BoxDecoration(
          border: Border.all(color: Colors.black),
          color: Colors.white24
      ),
      child: Text(number.toString()),

      // color: Colors.greenAccent,
    );
  }
}

class GraphBorderStepColumn extends StatelessWidget {
  const GraphBorderStepColumn({Key? key, required this.text, required this.step}) : super(key: key);
  final String text;
  final double step;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: 50,
      height: 25 * step,
      decoration: BoxDecoration(
          border: Border.all(color: Colors.black),
          color: Colors.white24
      ),
      child: Text(text),

      // color: Colors.greenAccent,
    );
  }
}
