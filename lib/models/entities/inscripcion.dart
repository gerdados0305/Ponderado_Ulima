// Entidad: Inscripcion
class Inscripcion {
  int? id;
  int usuarioId; // Clave foránea
  int cursoId; // Clave foránea
  String ciclo;
  int ano;
  String estado;
  double? nota; // Puede ser nulo (no NN)

  Inscripcion({
    this.id,
    required this.usuarioId,
    required this.cursoId,
    required this.ciclo,
    required this.ano,
    required this.estado,
    this.nota,
  });

  factory Inscripcion.fromJson(Map<String, dynamic> json) {
    return Inscripcion(
      id: json['id'],
      usuarioId: json['usuario_id'],
      cursoId: json['curso_id'],
      ciclo: json['ciclo'],
      ano: json['año'],
      estado: json['estado'],
      nota: json['nota']?.toDouble(), // Puede ser nulo, por eso el ?. y luego toDouble()
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'usuario_id': usuarioId,
      'curso_id': cursoId,
      'ciclo': ciclo,
      'año': ano,
      'estado': estado,
      'nota': nota,
    };
  }

  @override
  String toString() {
    return 'Inscripcion(id: $id, usuarioId: $usuarioId, cursoId: $cursoId, ciclo: $ciclo, año: $ano, estado: $estado, nota: $nota)';
  }
}