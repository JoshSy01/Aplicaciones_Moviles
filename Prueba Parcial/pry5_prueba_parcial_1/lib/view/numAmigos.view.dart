import 'package:flutter/material.dart';
import '../controller/numAmigos.controller.dart';

class Label extends StatelessWidget{
  final String text;

  Label({super.key, required this.text}); //Constructor

  @override
  Widget build(BuildContext context) =>
      Text(text,style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),);
}

class NumberField extends StatelessWidget{
  final TextEditingController controller;
  final String hint;

  NumberField({super.key, required this.controller, required this.hint});

  @override
  Widget build(BuildContext context) =>
      TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: hint,
          border: OutlineInputBorder(),
        ),
      );
}

class PrimaryButton extends StatelessWidget{
  final String text;
  final VoidCallback onPressed;

  PrimaryButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) =>
      ElevatedButton(
          onPressed:onPressed,
          child: Text(text)
      );
}

class DobleInput extends StatelessWidget{
  final TextEditingController a,b;
  DobleInput({super.key, required this.a, required this.b});

  @override
  Widget build(BuildContext context) =>
      Row(
        children: [
          Expanded(child: NumberField(controller: a, hint: 'A',)),
          SizedBox(width: 20,),
          Expanded(child: NumberField(controller: b, hint: 'B',)),
          SizedBox(width: 20,)
        ],
      );
}



//Organismo
class AnalisisCard extends StatefulWidget{
  AnalisisCard({super.key});

  @override
  State<AnalisisCard> createState() => _AnalisisCardState();
}

class _AnalisisCardState extends State<AnalisisCard>{
  final _a = TextEditingController();
  final _b = TextEditingController();
  final _controller = EjercicioController();
  String _resultado = '';
  void _calcular(){
    setState(() {
      _resultado = _controller.procesar(_a.text, _b.text);
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Label(text: 'Ingrese 2 números enteros'),
            SizedBox(height: 10,),
            DobleInput(a: _a, b: _b),
            SizedBox(height: 10,),
            PrimaryButton(text: "Calcular", onPressed: _calcular),
            SizedBox(height: 10,),
            Label(text: _resultado),
          ],
        ),
      ),
    );
  }
}

class NumerosPage extends StatelessWidget{
  NumerosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Números amigos'),
        backgroundColor: Colors.greenAccent,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: AnalisisCard(),
      ),

    );
  }



}