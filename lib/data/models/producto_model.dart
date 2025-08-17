// lib/data/models/producto_model.dart
class Producto {
  final String id;
  final String nombre;
  final String descripcion;
  final double precioMetroCuadrado;
  final double precioMetroLineal;
  final String tipoMedida; // "m2" o "ml"

  Producto({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.precioMetroCuadrado,
    required this.precioMetroLineal,
    required this.tipoMedida,
  });

  factory Producto.fromMap(Map<String, dynamic> map) {
    return Producto(
      id: map['id'] ?? '',
      nombre: map['nombre'] ?? '',
      descripcion: map['descripcion'] ?? '',
      precioMetroCuadrado: (map['precioMetroCuadrado'] ?? 0).toDouble(),
      precioMetroLineal: (map['precioMetroLineal'] ?? 0).toDouble(),
      tipoMedida: map['tipoMedida'] ?? 'm2',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'descripcion': descripcion,
      'precioMetroCuadrado': precioMetroCuadrado,
      'precioMetroLineal': precioMetroLineal,
      'tipoMedida': tipoMedida,
    };
  }
}
