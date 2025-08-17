class Product {
  final String id;
  final String nombre;
  final String descripcion;
  final double precioMetroCuadrado;
  final double precioMetroLineal;
  final String tipo; // "m2" o "ml"
  
  Product({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.precioMetroCuadrado,
    required this.precioMetroLineal,
    required this.tipo,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'descripcion': descripcion,
      'precioMetroCuadrado': precioMetroCuadrado,
      'precioMetroLineal': precioMetroLineal,
      'tipo': tipo,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] ?? '',
      nombre: map['nombre'] ?? '',
      descripcion: map['descripcion'] ?? '',
      precioMetroCuadrado: (map['precioMetroCuadrado'] ?? 0).toDouble(),
      precioMetroLineal: (map['precioMetroLineal'] ?? 0).toDouble(),
      tipo: map['tipo'] ?? 'm2',
    );
  }

  num get precio => 1;
}
