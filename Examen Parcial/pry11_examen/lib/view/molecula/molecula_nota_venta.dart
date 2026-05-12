import 'package:flutter/material.dart';
import '../../model/servicio_lavado_model.dart';
import '../atoms/atom_texto.dart';

class MoleculaNotaVenta extends StatelessWidget {
  final ServicioLavadoModelo modelo;

  const MoleculaNotaVenta({super.key, required this.modelo});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AtomoTexto('Cliente: ${modelo.nombreCliente}', fontWeight: FontWeight.bold),
          const Divider(),
          AtomoTexto('Vehículo: ${modelo.tipoVehiculo}'),
          AtomoTexto('Lavado: ${modelo.tipoLavado}'),
          AtomoTexto('Adicional: ${modelo.servicioAdicional}'),
          const Divider(),
          AtomoTexto('Subtotal: \$${modelo.subtotal.toStringAsFixed(2)}'),
          AtomoTexto('IVA (15%): \$${modelo.iva.toStringAsFixed(2)}'),
          const Divider(),
          AtomoTexto(
            'TOTAL: \$${modelo.total.toStringAsFixed(2)}',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ],
      ),
    );
  }
}