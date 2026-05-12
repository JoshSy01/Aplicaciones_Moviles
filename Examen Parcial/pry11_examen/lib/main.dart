import 'package:flutter/material.dart';
import 'themes/tema_app.dart';
import 'view/view_lavado.dart';
import 'view/view_nota_venta.dart';

void main() {
  runApp(const LavadoraApp());
}

class LavadoraApp extends StatelessWidget {
  const LavadoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lavadora de Autos',
      debugShowCheckedModeBanner: false,
      theme: TemaGeneral.claro,
      initialRoute: '/lavado',
      routes: {
        '/lavado': (context) => const VistaLavado(),
        '/notaVenta': (context) => const VistaNotaVenta(),
      },
    );
  }
}