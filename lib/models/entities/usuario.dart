import 'dart:convert';

class Usuario {
  int? id;
  String nombre;
  String usuario;
  String contrasena;
  int DNI;

  Usuario({
    this.id,
    required this.nombre,
    required this.usuario,
    required this.contrasena,
    required this.DNI,
  });

  factory Usuario.fromJson(Map<String, dynamic> json){
    return Usuario(
      id: json['id'],
      nombre: json['nombre'],
      usuario: json['usuario'],
      contrasena: json['contraseña'],
      DNI: json['DNI'],
    );
  }

    Map<String, dynamic> toMap() {
    return {
      'id' : id,
      'nombre' : nombre,
      'usuario' : usuario,
      'contraseña' : contrasena,
      'DNI' : DNI,
    };

  }
    @override
    String toString() {
      return 'Usuario(id: $id, nombre: $nombre, usuario: $usuario, contraseña: $contrasena, DNI: $DNI)';
    }
}


