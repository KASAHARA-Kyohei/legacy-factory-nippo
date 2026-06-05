import 'package:flutter/material.dart';
import 'base_text_number_text_field_container.dart';

class BaseDoubleNumberTextField extends StatelessWidget {
  const BaseDoubleNumberTextField({
    Key? key,
    required this.keyboardType,
    required this.controller,
    required this.color,
    required this.borderColor,
    required this.widthRate,
    required this.heightRate,
  }) : super(key: key);

  final TextInputType keyboardType;
  final TextEditingController controller;
  final Color color;
  final Color borderColor;
  final double widthRate;
  final double heightRate;
  @override
  Widget build(BuildContext context) {
    return NumberTextFieldContainer(
      color: color,
      borderColor: borderColor,
      widthRate: widthRate,
      heightRate: heightRate,
      child: TextFormField(
        onChanged: (value) {
          final newText = value.replaceAll(RegExp(r'[^\d.]'), ''); // 数字とピリオド以外を削除
          if (newText != value) {
            controller.text = newText; // 入力内容を修正
            controller.selection = TextSelection.fromPosition(TextPosition(offset: newText.length)); // カーソル位置を調整
          }
        },
        keyboardType: keyboardType,
        controller: controller,
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.only(left: 10),
        ),
      ),
    );
  }
}