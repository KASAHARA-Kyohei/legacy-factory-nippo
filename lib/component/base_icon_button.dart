import 'package:flutter/material.dart';

class BaseIconButton extends StatelessWidget {
  const BaseIconButton({
    Key? key,
    required this.onPressed,
    required this.heightRate,
    required this.widthRate,
    required this.color,
    required this.text,
    required this.icon,
    this.fontSize,
  }) : super(key: key);
  final void Function()? onPressed;
  final double heightRate;
  final double widthRate;
  final Color color;
  final String text;
  final Widget icon;
  final double? fontSize;

  @override
  Widget build(BuildContext context) {
    final maxHeight = MediaQuery.of(context).size.height;
    final maxWidth = MediaQuery.of(context).size.width;
    return Container(
      decoration: const BoxDecoration(boxShadow: [
        BoxShadow(
            color: Colors.black12,
            spreadRadius: 2,
            blurRadius: 10,
            offset: Offset(3, 3))
      ]),
      height: maxHeight * heightRate,
      width: maxWidth * widthRate,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(9),
        child: ElevatedButton.icon(
          icon: icon,
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
              backgroundColor: color,
              elevation: 20,
              shadowColor: Colors.black45),
          label: Text(text, style: TextStyle(fontSize: fontSize),),
        ),
      ),
    );
  }
}
