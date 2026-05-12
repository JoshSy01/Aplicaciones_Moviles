import 'package:flutter/material.dart';
import '../controller/lavado_controller.dart';
import 'atoms/atom_boton.dart';
import 'molecula/molecula_formulario.dart';
import '../themes/tema_app.dart';


class VistaLavado extends StatefulWidget {
  const VistaLavado({super.key});

  @override
  State<VistaLavado> createState() => _VistaLavadoState();
}

class _VistaLavadoState extends State<VistaLavado> {
  final TextEditingController _nombreController = TextEditingController();
  final LavadoControlador _controlador = LavadoControlador();

  String? _vehiculo;
  String? _lavado;
  String? _adicional = 'Ninguno';

  void _procesarLavado() {
    String nombre = _nombreController.text;

    String? error = _controlador.validarCampos(nombre, _vehiculo, _lavado);
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
      return;
    }

    final modelo = _controlador.generarCotizacion(
      nombre: nombre,
      vehiculo: _vehiculo!,
      lavado: _lavado!,
      adicional: _adicional ?? 'Ninguno',
    );

    Navigator.pushNamed(
      context,
      '/notaVenta',
      arguments: modelo,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Lavado'),
      ),
      body: Container(
        decoration: FondoApp.fondoClaro,
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            MoleculaFormulario(
              nombreController: _nombreController,
              vehiculoSeleccionado: _vehiculo,
              lavadoSeleccionado: _lavado,
              adicionalSeleccionado: _adicional,
              onVehiculoChanged: (val) => setState(() => _vehiculo = val),
              onLavadoChanged: (val) => setState(() => _lavado = val),
              onAdicionalChanged: (val) => setState(() => _adicional = val),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: AtomoBoton(
                texto: 'Calcular y Generar Nota',
                onPressed: _procesarLavado,

              ),
            ),
          ],
        ),
      ),
    );
  }
}