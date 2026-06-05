import 'package:flutter/material.dart';
import 'base_text_number_text_field_container.dart';

class UtilizationTextField extends StatelessWidget {
  const UtilizationTextField({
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
          final newText = value.replaceAll(RegExp(r'\D'), ''); // 数字とピリオド以外を削除
          if (newText != value) {
            controller.text = newText; // 入力内容を修正
            controller.selection = TextSelection.fromPosition(TextPosition(offset: newText.length)); // カーソル位置を調整
          }

          // 値が0から100の範囲外の場合はダイアログを表示
          final double parsedValue = double.tryParse(newText) ?? 0.0;
          if (parsedValue < 0 || parsedValue > 100 || newText.contains('.')) {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: const Text('エラー'),
                  content: const Text('正しい値が入力されていません。0から100の範囲で入力してください。'),
                  actions: <Widget>[
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('OK'),
                    ),
                  ],
                );
              },
            );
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
