class Curso {
  int? id;
  String nombre;
  int creditos;
  int? especialidadId; // Clave foránea, puede ser nulo (no NN)

  Curso({
    this.id,
    required this.nombre,
    required this.creditos,
    this.especialidadId,
  });

  factory Curso.fromJson(Map<String, dynamic> json) {
    return Curso(
      id: json['id'],
      nombre: json['nombre'],
      creditos: json['creditos'],
      especialidadId: json['especialidad_id'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'creditos': creditos,
      'especialidad_id': especialidadId,
    };
  }

  @override
  String toString() {
    return 'Curso(id: $id, nombre: $nombre, creditos: $creditos, especialidadId: $especialidadId)';
  }
}