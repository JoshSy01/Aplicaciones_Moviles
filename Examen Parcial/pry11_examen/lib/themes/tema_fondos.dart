import 'package:flutter/material.dart';
import 'esquema_color.dart';

class FondoApp{

  static const BoxDecoration degradadoPrincipal = BoxDecoration(
    gradient: LinearGradient(
      colors: [ColoresApp.secundario, ColoresApp.primario, ColoresApp.acento],
      begin: Alignment.bottomCenter,
      end: Alignment.bottomCenter
    ),
  );

  static const BoxDecoration fondoBlanco = BoxDecoration(
    color: Colors.white,
  );

  static const BoxDecoration fondoClaro = BoxDecoration(
    color: ColoresApp.fondo
  );
}