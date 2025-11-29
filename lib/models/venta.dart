class Venta {
  final int? id;
  final int usuarioId;
  final DateTime fecha;
  final double total;
  final List<ItemVenta> items;

  Venta({
    this.id,
    required this.usuarioId,
    required this.fecha,
    required this.total,
    required this.items,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'usuarioId': usuarioId,
      'fecha': fecha.toIso8601String(),
      'total': total,
    };
  }

  factory Venta.fromMap(Map<String, dynamic> map) {
    return Venta(
      id: map['id'],
      usuarioId: map['usuarioId'],
      fecha: DateTime.parse(map['fecha']),
      total: map['total'].toDouble(),
      items: [],
    );
  }

  @override
  String toString() {
    return 'Venta(id: $id, usuarioId: $usuarioId, total: $total, items: ${items.length})';
  }
}

class ItemVenta {
  final int? id;
  final int ventaId;
  final int productoId;
  final int cantidad;
  final double precioUnitario;

  ItemVenta({
    this.id,
    required this.ventaId,
    required this.productoId,
    required this.cantidad,
    required this.precioUnitario,
  });

  double get subtotal => cantidad * precioUnitario;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'ventaId': ventaId,
      'productoId': productoId,
      'cantidad': cantidad,
      'precioUnitario': precioUnitario,
    };
  }

  factory ItemVenta.fromMap(Map<String, dynamic> map) {
    return ItemVenta(
      id: map['id'],
      ventaId: map['ventaId'],
      productoId: map['productoId'],
      cantidad: map['cantidad'],
      precioUnitario: map['precioUnitario'].toDouble(),
    );
  }

  @override
  String toString() {
    return 'ItemVenta(id: $id, productoId: $productoId, cantidad: $cantidad)';
  }
}
