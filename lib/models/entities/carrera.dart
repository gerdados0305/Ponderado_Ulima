class Carrera {
  int? id;
  String nombre;
  int duracionCiclos;
  String? descripcion; // Puede ser nulo (text no implica NN)

  Carrera({
    this.id,
    required this.nombre,
    required this.duracionCiclos,
    this.descripcion,
  });

  factory Carrera.fromJson(Map<String, dynamic> json) {
    return Carrera(
      id: json['id'],
      nombre: json['nombre'],
      duracionCiclos: json['duracion_ciclos'],
      descripcion: json['descripcion'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'duracion_ciclos': duracionCiclos,
      'descripcion': descripcion,
    };
  }

  @override
  String toString() {
    return 'Carrera(id: $id, nombre: $nombre, duracionCiclos: $duracionCiclos, descripcion: $descripcion)';
  }
}