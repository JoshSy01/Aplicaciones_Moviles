class EjercicioModel {

  final int suma;
  final bool verificacion;
  final divicibles;


  EjercicioModel({
    required this.suma,
    required this.verificacion,
    required this.divicibles
  });


  static EjercicioModel calculos(int a, int b){
    final divicibles = <int>[];
    for(int i=1; i<a; i++){
      if(a%i==0){
        divicibles.add(i);
      }
    }

    final suma = divicibles.reduce((x,y)=>x+y);

    final bool verificacion = (suma==b);

    return EjercicioModel(suma: suma, verificacion: verificacion, divicibles: divicibles);

  }
}