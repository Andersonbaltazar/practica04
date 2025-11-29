import 'package:sqflite/sqflite.dart';
import 'database_helper.dart';
import '../models/usuario.dart';

class UsuarioRepository {
  final databaseHelper = DatabaseHelper();

  // CREATE
  Future<int> insertUsuario(Usuario usuario) async {
    final db = await databaseHelper.database;
    return await db.insert('usuarios', usuario.toMap());
  }

  // READ
  Future<List<Usuario>> getAllUsuarios() async {
    final db = await databaseHelper.database;
    final maps = await db.query('usuarios');
    return List.generate(maps.length, (i) => Usuario.fromMap(maps[i]));
  }

  Future<Usuario?> getUsuarioById(int id) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      'usuarios',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Usuario.fromMap(maps.first);
    }
    return null;
  }

  Future<Usuario?> getUsuarioByEmail(String email) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      'usuarios',
      where: 'email = ?',
      whereArgs: [email],
    );
    if (maps.isNotEmpty) {
      return Usuario.fromMap(maps.first);
    }
    return null;
  }

  Future<Usuario?> loginUsuario(String email, String password) async {
    final db = await databaseHelper.database;
    final maps = await db.query(
      'usuarios',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    if (maps.isNotEmpty) {
      return Usuario.fromMap(maps.first);
    }
    return null;
  }

  // UPDATE
  Future<int> updateUsuario(Usuario usuario) async {
    final db = await databaseHelper.database;
    return await db.update(
      'usuarios',
      usuario.toMap(),
      where: 'id = ?',
      whereArgs: [usuario.id],
    );
  }

  // DELETE
  Future<int> deleteUsuario(int id) async {
    final db = await databaseHelper.database;
    return await db.delete(
      'usuarios',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
