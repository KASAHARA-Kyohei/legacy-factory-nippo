import 'package:flutter/material.dart';
import 'text_field_container.dart';

class BaseTextField extends StatelessWidget {
  const BaseTextField({
    Key? key,
    required this.keybordType,
    required this.controller,
    required this.color,
    required this.borderColor,
    this.hintText, required this.widthRate,
  }) : super(key: key);
  final TextInputType keybordType;
  final TextEditingController controller;
  final Color color;
  final Color borderColor;
  final String? hintText;
  final double widthRate;
  @override
  Widget build(BuildContext context) {
    return TextFieldContainer(
        color: color,
        borderColor: borderColor,
        widthRate: widthRate,
        child: TextFormField(
          // RoundedTextField生成時に各プロパティ取得
          keyboardType: keybordType,
          controller: controller,
          decoration: InputDecoration(
            hintText: hintText,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.only(left: 10),
          ),
        ));
  }
}
