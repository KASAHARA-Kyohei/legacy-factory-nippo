
import '../importer.dart';

class BaseText extends StatelessWidget {
  const BaseText({Key? key, required this.text, required this.size}) : super(key: key);
  final String text;
  final double size;
  @override
  Widget build(BuildContext context) {
    return Text(text, style: TextStyle(fontSize: size),);
  }
}
