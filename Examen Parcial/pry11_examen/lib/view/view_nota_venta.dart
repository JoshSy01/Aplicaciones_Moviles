import 'package:flutter/material.dart';
import '../model/servicio_lavado_model.dart';
import 'atoms/atom_boton.dart';
import 'molecula/molecula_nota_venta.dart';
import '../themes/tema_app.dart';

class VistaNotaVenta extends StatelessWidget {
  const VistaNotaVenta({super.key});

  @override
  Widget build(BuildContext context) {
    final modelo = ModalRoute.of(context)!.settings.arguments as ServicioLavadoModelo;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nota de Venta'),
      ),
      body: Container(
        decoration: FondoApp.fondoClaro,
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            MoleculaNotaVenta(modelo: modelo),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: AtomoBoton(
                texto: 'Nuevo Lavado',
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}