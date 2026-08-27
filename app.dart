void main() {

  List<Vehiculo> vehiculos = [];

  vehiculos.add(
      Carro("Toyota", "Corolla",
      anio: 2012,
     estado: "activo",
     numeroPuertas: 4));
  vehiculos.add(
      Motocicleta("Yamaha", "FZ",
      anio: 2020,
      estado: "activo",
      cilindraje: 250));
  for (Vehiculo v in vehiculos) {
    v.mostrarInfo();
    print( "Costo servicio: ${v.calcularCostoServicio()}");
    print("-------------------");
  }
}
  class Vehiculo {
  String marca;
  String modelo;
  int? anio;
  String? _estado;

  Vehiculo(this.marca,this.modelo, {this.anio, String? estado}): _estado = estado;

  void mostrarInfo(){
    print('La marca es $marca');
    print('El modelo es $modelo');
    print('El año es $anio');
    print('El estado es $_estado');
  }
  double calcularCostoServicio(){
    return 0.0;
  }

  void setEstado(String valor){
    _estado=valor;
  }

  String getEstado(){
    return this._estado!;
  }
}
import 'vehiculo.dart';

class Moto extends Vehiculo {
  int cilindraje;
  Moto(this.cilindraje,String marca, String modelo, {int? anio, String? estado})
      :super(marca, modelo, anio: anio, estado: estado);

  @override
  double calcularCostoServicio() {
    if (getEstado() == 'inactivo') {
      print("Motocicleta $marca no disponible para servicio");
      return 0;
    }

    double costo = 50000;
    if (getEstado() == 'activo') {
      if (cilindraje > 200) {
        costo += 25.000;
      }else{
        costo += 10.000;
      }
    }

    if (anio! > 5) {
      costo += 10.000;
    }

    return costo;
  }


}
import 'vehiculo.dart';

class Carro extends Vehiculo {
  int numeroPuertas;

  Carro(this.numeroPuertas, String marca, String modelo, {int? anio, String? estado})
      : super(marca, modelo, anio: anio, estado: estado);

  @override
  double calcularCostoServicio() {
    if (getEstado() == 'inactivo') {
      print("Vehículo $marca no disponible para servicio");
      return 0;
    }

    double costo = 50000;

    if (getEstado() == 'activo') {
      if (numeroPuertas >= 4) {
        costo += 20000;
      } else if ((anio ?? 0) > 10) {
        costo += 15000;
      } else {
        costo += 10000;
      }
    }
    return costo;
  }

  bool esFamiliar() => numeroPuertas > 4;
}