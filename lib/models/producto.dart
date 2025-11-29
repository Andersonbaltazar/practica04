class Producto {
  final int? id;
  final String nombre;
  final String descripcion;
  final double precio;
  final int cantidad;
  final String categoria; // ej: 'Laptop', 'Celular', 'Monitor', etc
  final String marca;
  final String modelo;

  Producto({
    this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.cantidad,
    required this.categoria,
    required this.marca,
    required this.modelo,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'descripcion': descripcion,
      'precio': precio,
      'cantidad': cantidad,
      'categoria': categoria,
      'marca': marca,
      'modelo': modelo,
    };
  }

  factory Producto.fromMap(Map<String, dynamic> map) {
    return Producto(
      id: map['id'],
      nombre: map['nombre'],
      descripcion: map['descripcion'],
      precio: map['precio'].toDouble(),
      cantidad: map['cantidad'],
      categoria: map['categoria'],
      marca: map['marca'],
      modelo: map['modelo'],
    );
  }

  @override
  String toString() {
    return 'Producto(id: $id, nombre: $nombre, precio: $precio, cantidad: $cantidad)';
  }

  Producto copyWith({
    int? id,
    String? nombre,
    String? descripcion,
    double? precio,
    int? cantidad,
    String? categoria,
    String? marca,
    String? modelo,
  }) {
    return Producto(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      descripcion: descripcion ?? this.descripcion,
      precio: precio ?? this.precio,
      cantidad: cantidad ?? this.cantidad,
      categoria: categoria ?? this.categoria,
      marca: marca ?? this.marca,
      modelo: modelo ?? this.modelo,
    );
  }
}
