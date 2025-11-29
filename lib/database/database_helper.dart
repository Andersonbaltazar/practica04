import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() {
    return _instance;
  }

  DatabaseHelper._internal();

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'inventario.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // Crear tabla de usuarios
    await db.execute('''
      CREATE TABLE usuarios (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        email TEXT UNIQUE NOT NULL,
        password TEXT NOT NULL,
        rol TEXT NOT NULL
      )
    ''');

    // Crear tabla de productos
    await db.execute('''
      CREATE TABLE productos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        descripcion TEXT,
        precio REAL NOT NULL,
        cantidad INTEGER NOT NULL,
        categoria TEXT NOT NULL,
        marca TEXT NOT NULL,
        modelo TEXT NOT NULL
      )
    ''');

    // Crear tabla de ventas
    await db.execute('''
      CREATE TABLE ventas (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        usuarioId INTEGER NOT NULL,
        fecha TEXT NOT NULL,
        total REAL NOT NULL,
        FOREIGN KEY (usuarioId) REFERENCES usuarios(id)
      )
    ''');

    // Crear tabla de items de venta
    await db.execute('''
      CREATE TABLE item_ventas (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        ventaId INTEGER NOT NULL,
        productoId INTEGER NOT NULL,
        cantidad INTEGER NOT NULL,
        precioUnitario REAL NOT NULL,
        FOREIGN KEY (ventaId) REFERENCES ventas(id),
        FOREIGN KEY (productoId) REFERENCES productos(id)
      )
    ''');

    // Insertar usuario de prueba
    await db.insert('usuarios', {
      'nombre': 'Admin',
      'email': 'admin@inventario.com',
      'password': 'admin123',
      'rol': 'administrador'
    });

    await db.insert('usuarios', {
      'nombre': 'Vendedor',
      'email': 'vendedor@inventario.com',
      'password': 'vend123',
      'rol': 'vendedor'
    });
  }

  // Métodos para cerrar la base de datos
  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
    }
  }
}
