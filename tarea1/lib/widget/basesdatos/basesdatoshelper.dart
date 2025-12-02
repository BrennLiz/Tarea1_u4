import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class Basedatoshelper {
  static final Basedatoshelper _instance = Basedatoshelper._internal();
  factory Basedatoshelper() => _instance;

  Basedatoshelper._internal();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'contactos.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE contactos(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            clave TEXT NOT NULL,
            nombre TEXT NOT NULL,
            correo TEXT NOT NULL
          )
        ''');
      },
    );
  }

  // INSERTAR
  Future<int> insertar(String clave, String nombre, String correo) async {
    final db = await database;
    return await db.insert('contactos', {
      'clave': clave,
      'nombre': nombre,
      'correo': correo,
    });
  }

  // OBTENER LISTA
  Future<List<Map<String, dynamic>>> obtenerContactos() async {
    final db = await database;
    return await db.query('contactos');
  }

  // ELIMINAR
  Future<int> eliminar(int id) async {
    final db = await database;
    return await db.delete('contactos', where: 'id = ?', whereArgs: [id]);
  }
}