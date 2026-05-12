import 'package:flutter/material.dart';

class AtomoCampoTexto extends StatelessWidget {
  final String hint;
  final TextEditingController controlador;

  const AtomoCampoTexto({
    super.key,
    required this.hint,
    required this.controlador,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controlador,
      decoration: InputDecoration(
        labelText: hint,
      ),
    );
  }
}