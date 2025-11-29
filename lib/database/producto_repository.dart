import 'package:sqflite/sqflite.dart';
import 'database_helper.dart';
import '../models/producto.dart';

class ProductoRepository {
  final databaseHelper = DatabaseHelper();

  // CREATE
  Future<int> insertProducto(Producto producto) async {
    final db = await databaseHelper.database;
    return await db.insert('productos', producto.toMap());
  }

  // READ
  Future<List<Producto>> getAllProductos() async {
    final db = await databaseHelper.database;
    final maps = await db.query('productos');
    return List.generate(maps.length, (i) => Producto.fromMap(maps[i]));
  }

  Future<Producto?> getProductoById(int id) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      'productos',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Producto.fromMap(maps.first);
    }
    return null;
  }

  Future<List<Producto>> getProductosByCategoria(String categoria) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      'productos',
      where: 'categoria = ?',
      whereArgs: [categoria],
    );
    return List.generate(maps.length, (i) => Producto.fromMap(maps[i]));
  }

  Future<List<Producto>> searchProductos(String searchTerm) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      'productos',
      where: 'nombre LIKE ? OR descripcion LIKE ? OR marca LIKE ?',
      whereArgs: ['%$searchTerm%', '%$searchTerm%', '%$searchTerm%'],
    );
    return List.generate(maps.length, (i) => Producto.fromMap(maps[i]));
  }

  // UPDATE
  Future<int> updateProducto(Producto producto) async {
    final db = await databaseHelper.database;
    return await db.update(
      'productos',
      producto.toMap(),
      where: 'id = ?',
      whereArgs: [producto.id],
    );
  }

  // DELETE
  Future<int> deleteProducto(int id) async {
    final db = await databaseHelper.database;
    return await db.delete(
      'productos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Obtener cantidad total en inventario
  Future<int> getTotalInventario() async {
    final db = await databaseHelper.database;
    final result = await db.rawQuery('SELECT SUM(cantidad) as total FROM productos');
    return result.first['total'] as int? ?? 0;
  }

  // Obtener productos con bajo stock (cantidad <= 5)
  Future<List<Producto>> getProductosBajoStock() async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      'productos',
      where: 'cantidad <= ?',
      whereArgs: [5],
    );
    return List.generate(maps.length, (i) => Producto.fromMap(maps[i]));
  }

  // Obtener categorías disponibles
  Future<List<String>> getCategorias() async {
    final db = await databaseHelper.database;
    final maps = await db.rawQuery('SELECT DISTINCT categoria FROM productos ORDER BY categoria');
    return List.generate(maps.length, (i) => maps[i]['categoria'] as String);
  }
}
