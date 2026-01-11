import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../ticket_model.dart';

class DBHelper {
  static Database? _db;

  /* ================= DATABASE INIT ================= */
  static Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  static Future<Database> _initDb() async {
    final path = join(await getDatabasesPath(), 'app.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // USER TABLE
        await db.execute('''
          CREATE TABLE users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            email TEXT,
            password TEXT
          )
        ''');

        // TICKET TABLE
        await db.execute('''
          CREATE TABLE tickets (
            id TEXT PRIMARY KEY,
            name TEXT,
            title TEXT,
            date TEXT,
            location TEXT,
            seat TEXT,
            price INTEGER,
            qty INTEGER,
            serviceFee INTEGER,
            active INTEGER
          )
        ''');

        // DEFAULT USER (LOGIN)
        await db.insert('users', {
          'email': 'admin',
          'password': '123',
        });
      },
    );
  }

  /* ================= LOGIN ================= */
  static Future<bool> login(String email, String password) async {
    final database = await db;
    final result = await database.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
    );
    return result.isNotEmpty;
  }

  /* ================= TICKET CRUD ================= */

  // CREATE
  static Future<void> insertTicket(Ticket ticket) async {
    final database = await db;
    await database.insert(
      'tickets',
      ticket.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // READ
  static Future<List<Ticket>> getTickets() async {
    final database = await db;
    final result = await database.query(
      'tickets',
      orderBy: 'date DESC',
    );

    return result.map((e) => Ticket.fromMap(e)).toList();
  }

  // UPDATE
  static Future<void> updateTicket(Ticket ticket) async {
    final database = await db;
    await database.update(
      'tickets',
      ticket.toMap(),
      where: 'id = ?',
      whereArgs: [ticket.id],
    );
  }

  // DELETE
  static Future<void> deleteTicket(String id) async {
    final database = await db;
    await database.delete(
      'tickets',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // DELETE ALL (optional, buat testing)
  static Future<void> clearTickets() async {
    final database = await db;
    await database.delete('tickets');
  }
}
