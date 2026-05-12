import 'package:flutter/material.dart';

class AtomoBoton extends StatelessWidget {
  final String texto;
  final VoidCallback onPressed;

  const AtomoBoton({
    super.key,
    required this.texto,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(texto, style: const TextStyle(fontSize: 16)),
    );
  }
}