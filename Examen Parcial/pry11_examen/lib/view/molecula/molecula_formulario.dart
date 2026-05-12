import 'package:flutter/material.dart';
import '../atoms/atom_campo_texto.dart';
import '../atoms/atom_selector.dart';

class MoleculaFormulario extends StatelessWidget {
  final TextEditingController nombreController;
  final String? vehiculoSeleccionado;
  final String? lavadoSeleccionado;
  final String? adicionalSeleccionado;
  final ValueChanged<String?> onVehiculoChanged;
  final ValueChanged<String?> onLavadoChanged;
  final ValueChanged<String?> onAdicionalChanged;

  const MoleculaFormulario({
    super.key,
    required this.nombreController,
    required this.vehiculoSeleccionado,
    required this.lavadoSeleccionado,
    required this.adicionalSeleccionado,
    required this.onVehiculoChanged,
    required this.onLavadoChanged,
    required this.onAdicionalChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AtomoCampoTexto(
          hint: 'Nombre del Cliente',
          controlador: nombreController,
        ),
        const SizedBox(height: 15),
        AtomoSelector(
          hint: 'Tipo de Vehículo',
          valorActual: vehiculoSeleccionado,
          opciones: const ['Auto', 'Camioneta', 'Moto'],
          onChanged: onVehiculoChanged,
        ),
        const SizedBox(height: 15),
        AtomoSelector(
          hint: 'Tipo de Lavado',
          valorActual: lavadoSeleccionado,
          opciones: const ['Básico', 'Completo', 'Premium'],
          onChanged: onLavadoChanged,
        ),
        const SizedBox(height: 15),
        AtomoSelector(
          hint: 'Servicio Adicional (Opcional)',
          valorActual: adicionalSeleccionado,
          opciones: const ['Ninguno', 'Encerado', 'Aspirado'],
          onChanged: onAdicionalChanged,
        ),
      ],
    );
  }
}