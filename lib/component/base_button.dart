import 'package:flutter/material.dart';

class BaseButton extends StatelessWidget {
  const BaseButton(
      {Key? key,
      required this.onPressed,
      required this.widthRate,
      required this.color,
      required this.text})
      : super(key: key);
  final void Function()? onPressed;
  final double widthRate;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    final maxWidth = MediaQuery.of(context).size.width;
    return Container(
      decoration: const BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            spreadRadius: 2,
            blurRadius: 10,
            offset: Offset(3,3)
          )
        ]
      ),
      width: maxWidth * widthRate,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(9),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(backgroundColor: color,
          elevation: 20,
          shadowColor: Colors.black45),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
            child: Text(text),
          ),
        ),
      ),
    );
  }
}
