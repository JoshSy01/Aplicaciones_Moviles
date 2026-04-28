import 'package:flutter/material.dart';
import 'view/numAmigos.view.dart';

void main(){
  runApp(NumerosPagePrincipal());
}

class NumerosPagePrincipal extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: NumerosPage(),
    );
  }
}