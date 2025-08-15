class Especialidad {
  int? id;
  String nombre;
  String? descripcion; // Puede ser nulo (text no implica NN)
  int carreraId; // Clave foránea

  Especialidad({
    this.id,
    required this.nombre,
    this.descripcion,
    required this.carreraId,
  });

  factory Especialidad.fromJson(Map<String, dynamic> json) {
    return Especialidad(
      id: json['id'],
      nombre: json['nombre'],
      descripcion: json['descripcion'],
      carreraId: json['carrera_id'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'descripcion': descripcion,
      'carrera_id': carreraId,
    };
  }

  @override
  String toString() {
    return 'Especialidad(id: $id, nombre: $nombre, descripcion: $descripcion, carreraId: $carreraId)';
  }
}