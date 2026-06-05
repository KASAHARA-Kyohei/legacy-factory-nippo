import 'package:flutter/material.dart';

class NumberTextFieldContainer extends StatelessWidget {
  const NumberTextFieldContainer(
      {Key? key,
        required this.color,
        required this.borderColor,
        required this.child,
        required this.widthRate, required this.heightRate})
      : super(key: key);
  final Color color;
  final Color borderColor;
  final Widget child;
  final double heightRate;
  final double widthRate;
  @override
  Widget build(BuildContext context) {
    // 端末サイズ取得
    final size = MediaQuery.of(context).size;
    final double height = size.height;
    final double width = size.width;

    return Center(
      child: Container(
        alignment: Alignment.center,
        // TFの色と大きさを指定　小要素も
        margin: const EdgeInsets.symmetric(vertical: 8),
        height: height * heightRate,
        width: width * widthRate,
        decoration: BoxDecoration(
          // 全方向に線
          border: Border.all(color: borderColor),
          color: color,
          borderRadius: BorderRadius.circular(10),
        ),
        child: child,
      ),
    );
  }
}
