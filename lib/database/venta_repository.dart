import 'package:sqflite/sqflite.dart';
import 'database_helper.dart';
import '../models/venta.dart';

class VentaRepository {
  final databaseHelper = DatabaseHelper();

  // CREATE
  Future<int> insertVenta(Venta venta) async {
    final db = await databaseHelper.database;
    return await db.insert('ventas', venta.toMap());
  }

  Future<int> insertItemVenta(ItemVenta itemVenta) async {
    final db = await databaseHelper.database;
    return await db.insert('item_ventas', itemVenta.toMap());
  }

  // READ
  Future<List<Venta>> getAllVentas() async {
    final db = await databaseHelper.database;
    final maps = await db.query('ventas', orderBy: 'fecha DESC');
    
    List<Venta> ventas = [];
    for (var map in maps) {
      final venta = Venta.fromMap(map);
      final items = await getItemsVenta(venta.id!);
      ventas.add(Venta(
        id: venta.id,
        usuarioId: venta.usuarioId,
        fecha: venta.fecha,
        total: venta.total,
        items: items,
      ));
    }
    return ventas;
  }

  Future<Venta?> getVentaById(int id) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      'ventas',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      final venta = Venta.fromMap(maps.first);
      final items = await getItemsVenta(id);
      return Venta(
        id: venta.id,
        usuarioId: venta.usuarioId,
        fecha: venta.fecha,
        total: venta.total,
        items: items,
      );
    }
    return null;
  }

  Future<List<Venta>> getVentasByUsuario(int usuarioId) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      'ventas',
      where: 'usuarioId = ?',
      whereArgs: [usuarioId],
      orderBy: 'fecha DESC',
    );
    
    List<Venta> ventas = [];
    for (var map in maps) {
      final venta = Venta.fromMap(map);
      final items = await getItemsVenta(venta.id!);
      ventas.add(Venta(
        id: venta.id,
        usuarioId: venta.usuarioId,
        fecha: venta.fecha,
        total: venta.total,
        items: items,
      ));
    }
    return ventas;
  }

  Future<List<ItemVenta>> getItemsVenta(int ventaId) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      'item_ventas',
      where: 'ventaId = ?',
      whereArgs: [ventaId],
    );
    return List.generate(maps.length, (i) => ItemVenta.fromMap(maps[i]));
  }

  // UPDATE
  Future<int> updateVenta(Venta venta) async {
    final db = await databaseHelper.database;
    return await db.update(
      'ventas',
      venta.toMap(),
      where: 'id = ?',
      whereArgs: [venta.id],
    );
  }

  // DELETE
  Future<int> deleteVenta(int id) async {
    final db = await databaseHelper.database;
    await db.delete(
      'item_ventas',
      where: 'ventaId = ?',
      whereArgs: [id],
    );
    return await db.delete(
      'ventas',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> deleteItemVenta(int id) async {
    final db = await databaseHelper.database;
    return await db.delete(
      'item_ventas',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Reportes
  Future<double> getTotalVentas() async {
    final db = await databaseHelper.database;
    final result = await db.rawQuery('SELECT SUM(total) as total FROM ventas');
    return (result.first['total'] as num?)?.toDouble() ?? 0.0;
  }

  Future<int> getCountVentas() async {
    final db = await databaseHelper.database;
    final result = await db.rawQuery('SELECT COUNT(*) as count FROM ventas');
    return (result.first['count'] as int?) ?? 0;
  }

  Future<List<Map<String, dynamic>>> getVentasPorProducto() async {
    final db = await databaseHelper.database;
    return await db.rawQuery('''
      SELECT p.nombre, SUM(iv.cantidad) as totalVendido, SUM(iv.cantidad * iv.precioUnitario) as ingresos
      FROM item_ventas iv
      JOIN productos p ON iv.productoId = p.id
      GROUP BY iv.productoId
      ORDER BY totalVendido DESC
    ''');
  }

  Future<List<Map<String, dynamic>>> getVentasPorMes() async {
    final db = await databaseHelper.database;
    return await db.rawQuery('''
      SELECT strftime('%Y-%m', fecha) as mes, COUNT(*) as totalVentas, SUM(total) as montoTotal
      FROM ventas
      GROUP BY mes
      ORDER BY mes DESC
      LIMIT 12
    ''');
  }
}
