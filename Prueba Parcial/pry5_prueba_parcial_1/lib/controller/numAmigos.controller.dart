import '../model/numAmigos.model.dart';

class EjercicioController {

  String procesar(String sa, String sb){
    try{

      final a=int.parse(sa);
      final b=int.parse(sb);

      final r = EjercicioModel.calculos(a, b);

      return ''' 
      Resultados:
      Numero 1: ${a} 
      Numero 2: ${b} 
      Divicibles del numero 1: ${r.divicibles}
      Suma Divicibles: ${r.suma}
      Verificacion: ${r.verificacion ? "El número 1 es amigo del número 2":"El número 1 no es amigo del número 2"}
      
      ''';

    } catch(e){
      return "Ingrese valores validos";
    }

  }
}