import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  DatabaseService._internal();

  static final DatabaseService instance = DatabaseService._internal();

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final dbFilePath = join(dbPath, 'lumina_app.db');

    return await openDatabase(
      dbFilePath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            email TEXT NOT NULL UNIQUE,
            password TEXT NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE session(
            id INTEGER PRIMARY KEY,
            user_id INTEGER
          )
        ''');

        await db.insert('session', {
          'id': 1,
          'user_id': null,
        });
      },
    );
  }

  Future<int> createUser({
    required String name,
    required String email,
    required String password,
  }) async {
    final db = await database;

    return await db.insert(
      'users',
      {
        'name': name.trim(),
        'email': email.trim().toLowerCase(),
        'password': password,
      },
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  Future<Map<String, dynamic>?> getUserByEmail(String email) async {
    final db = await database;

    final result = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email.trim().toLowerCase()],
      limit: 1,
    );

    if (result.isEmpty) return null;
    return result.first;
  }

  Future<Map<String, dynamic>?> login({
    required String email,
    required String password,
  }) async {
    final db = await database;

    final result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email.trim().toLowerCase(), password],
      limit: 1,
    );

    if (result.isEmpty) return null;

    final user = result.first;

    await db.update(
      'session',
      {'user_id': user['id']},
      where: 'id = ?',
      whereArgs: [1],
    );

    return user;
  }

  Future<void> logout() async {
    final db = await database;

    await db.update(
      'session',
      {'user_id': null},
      where: 'id = ?',
      whereArgs: [1],
    );
  }

  Future<Map<String, dynamic>?> getCurrentUser() async {
    final db = await database;

    final sessionResult = await db.query(
      'session',
      where: 'id = ?',
      whereArgs: [1],
      limit: 1,
    );

    if (sessionResult.isEmpty) return null;

    final userId = sessionResult.first['user_id'];
    if (userId == null) return null;

    final users = await db.query(
      'users',
      where: 'id = ?',
      whereArgs: [userId],
      limit: 1,
    );

    if (users.isEmpty) return null;
    return users.first;
  }

  Future<bool> emailExists(String email) async {
    final user = await getUserByEmail(email);
    return user != null;
  }
}