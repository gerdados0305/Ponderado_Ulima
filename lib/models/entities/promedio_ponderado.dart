// Entidad: PromedioPonderado
class PromedioPonderado {
  int? id;
  int usuarioId; // Clave foránea
  int ciclos;
  int totalCreditos;
  double promedio;

  PromedioPonderado({
    this.id,
    required this.usuarioId,
    required this.ciclos,
    required this.totalCreditos,
    required this.promedio,
  });

  factory PromedioPonderado.fromJson(Map<String, dynamic> json) {
    return PromedioPonderado(
      id: json['id'],
      usuarioId: json['usuario_id'],
      ciclos: json['ciclos'],
      totalCreditos: json['total_creditos'],
      promedio: json['prom'].toDouble(), // Asegura que sea double
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'usuario_id': usuarioId,
      'ciclos': ciclos,
      'total_creditos': totalCreditos,
      'promedio': promedio,
    };
  }

  @override
  String toString() {
    return 'PromedioPonderado(id: $id, usuarioId: $usuarioId, ciclos: $ciclos, totalCreditos: $totalCreditos, promedio: $promedio)';
  }
}