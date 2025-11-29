class Usuario {
  final int? id;
  final String nombre;
  final String email;
  final String password;
  final String rol; // 'vendedor' o 'administrador'

  Usuario({
    this.id,
    required this.nombre,
    required this.email,
    required this.password,
    required this.rol,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'email': email,
      'password': password,
      'rol': rol,
    };
  }

  factory Usuario.fromMap(Map<String, dynamic> map) {
    return Usuario(
      id: map['id'],
      nombre: map['nombre'],
      email: map['email'],
      password: map['password'],
      rol: map['rol'],
    );
  }

  @override
  String toString() {
    return 'Usuario(id: $id, nombre: $nombre, email: $email, rol: $rol)';
  }
}
