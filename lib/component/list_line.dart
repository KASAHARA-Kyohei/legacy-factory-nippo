import '../importer.dart';

class TimeLine extends StatelessWidget {
  const TimeLine({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Divider(
      color: Colors.grey,
      thickness: 1,
      indent: 1,
      endIndent: 1,
    );
  }
}

class NumberLine extends StatelessWidget {
  const NumberLine({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Divider(
      color: Colors.black,
      thickness: 2,
      indent: 15,
      endIndent: 15,
    );
  }
}
