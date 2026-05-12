import 'package:flutter/material.dart';

class AtomoTexto extends StatelessWidget {
  final String texto;
  final double fontSize;
  final FontWeight fontWeight;
  final Color color;

  const AtomoTexto(
      this.texto, {
        super.key,
        this.fontSize = 16,
        this.fontWeight = FontWeight.normal,
        this.color = Colors.black87,
      });

  @override
  Widget build(BuildContext context) {
    return Text(
      texto,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
      ),
    );
  }
}