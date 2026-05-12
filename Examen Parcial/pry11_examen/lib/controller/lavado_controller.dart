import '../model/servicio_lavado_model.dart';

class LavadoControlador {

  String? validarCampos(String nombre, String? vehiculo, String? lavado) {

    if (nombre.trim().isEmpty)
      return 'El nombre es obligatorio';

    if (vehiculo == null || vehiculo.isEmpty)
      return 'Seleccione un vehículo';

    if (lavado == null || lavado.isEmpty)
      return 'Seleccione un tipo de lavado';

    return null;
  }


  double _obtenerPrecioBase(String vehiculo, String lavado) {
    double precio = 0;

    switch (vehiculo) {
      case 'Auto': precio += 5.0; break;
      case 'Camioneta': precio += 8.0; break;
      case 'Moto': precio += 3.0; break;
    }

    switch (lavado) {
      case 'Completo': precio += 5.0; break;
      case 'Premium': precio += 10.0; break;

    }
    return precio;
  }


  double _obtenerPrecioAdicional(String? adicional) {
    switch (adicional) {
      case 'Encerado': return 4.0;
      case 'Aspirado': return 3.0;
      default: return 0.0;
    }
  }


  ServicioLavadoModelo generarCotizacion({required String nombre, required String vehiculo,
    required String lavado, required String adicional,}) {

    double base = _obtenerPrecioBase(vehiculo, lavado);
    double extra = _obtenerPrecioAdicional(adicional);

    double subtotal = base + extra;
    double iva = subtotal * 0.15;
    double total = subtotal + iva;

    return ServicioLavadoModelo(
      nombreCliente: nombre,
      tipoVehiculo: vehiculo,
      tipoLavado: lavado,
      servicioAdicional: adicional.isEmpty ? 'Ninguno' : adicional,
      subtotal: subtotal,
      iva: iva,
      total: total,
    );
  }
}