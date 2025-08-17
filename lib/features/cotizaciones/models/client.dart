class Client {
  final String id;
  final String nombre;
  final String correo;
  final String telefono;
  final String direccion;

  Client({
    required this.id,
    required this.nombre,
    required this.correo,
    required this.telefono,
    required this.direccion,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'correo': correo,
      'telefono': telefono,
      'direccion': direccion,
    };
  }

  factory Client.fromMap(Map<String, dynamic> map) {
    return Client(
      id: map['id'] ?? '',
      nombre: map['nombre'] ?? '',
      correo: map['correo'] ?? '',
      telefono: map['telefono'] ?? '',
      direccion: map['direccion'] ?? '',
    );
  }
}
