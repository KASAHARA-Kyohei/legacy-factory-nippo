import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'base_text_number_text_field_container.dart';

class BaseNumberInsertTextField extends StatelessWidget {
  const BaseNumberInsertTextField({
    Key? key,
    required this.keybordType,
    required this.controller,
    required this.color,
    required this.borderColor,
    required this.widthRate,
    required this.heightRate,
    required this.text,
  }) : super(key: key);
  final TextInputType keybordType;
  final TextEditingController controller;
  final Color color;
  final Color borderColor;
  final double widthRate;
  final double heightRate;
  final String text;
  @override
  Widget build(BuildContext context) {
    return NumberTextFieldContainer(
        color: color,
        borderColor: borderColor,
        widthRate: widthRate,
        heightRate: heightRate,
        child: TextFormField(
          inputFormatters: [NumberTextInputFormatter()],
          // RoundedTextField生成時に各プロパティ取得
          keyboardType: keybordType,
          controller: controller,
          decoration: InputDecoration(
            hintText: text,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.only(left: 10),
          ),
        ));
  }
}

class NumberTextInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) {
      return newValue.copyWith(text: '');
    }

    final int? parsedValue = int.tryParse(newValue.text);
    // null以外0 ~ 999なら入力受付
    if (parsedValue != null && parsedValue >= 0 && parsedValue <= 999) {
      return newValue;
    } else {
      return oldValue;
    }
  }
}
