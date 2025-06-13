import 'package:flutter/material.dart';

class OrDivider extends StatelessWidget {
  final String text;
  final double lineWidth;
  final Color color;
  final TextStyle? textStyle;

  const OrDivider({
    Key? key,
    this.text = 'or',
    this.lineWidth = 120,
    this.color = const Color(0xFF8E8EA9),
    this.textStyle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final style = textStyle ??
        TextStyle(
          color: color,
          fontSize: 20,
          fontFamily: 'Mulish',
          fontWeight: FontWeight.w300,
          height: 1.2,
          letterSpacing: 0.05,
        );

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: lineWidth,
          height: 1,
          color: color,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(text, style: style),
        ),
        Container(
          width: lineWidth,
          height: 1,
          color: color,
        ),
      ],
    );
  }
}
