import 'package:flutter/material.dart';

class AtomoSelector extends StatelessWidget {
  final String hint;
  final String? valorActual;
  final List<String> opciones;
  final ValueChanged<String?> onChanged;

  const AtomoSelector({super.key, required this.hint, required this.valorActual,
    required this.opciones, required this.onChanged,});

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: valorActual,
      decoration: InputDecoration(labelText: hint),
      items: opciones.map((String opcion) {
        return DropdownMenuItem(
          value: opcion,
          child: Text(opcion),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}