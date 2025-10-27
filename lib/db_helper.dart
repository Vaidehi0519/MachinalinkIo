// lib/db_helper.dart
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final docsDir = await getApplicationDocumentsDirectory();
    final path = join(docsDir.path, 'mqtt_messages.db');
    return await openDatabase(path, version: 1, onCreate: (db, v) async {
      await db.execute('''
        CREATE TABLE messages (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          topic TEXT,
          payload TEXT,
          timestamp INTEGER
        )
      ''');
    });
  }

  Future<int> insertMessage(String topic, String payload) async {
    final db = await database;
    final row = {
      'topic': topic,
      'payload': payload,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    };
    return await db.insert('messages', row);
  }

  Future<List<Map<String, dynamic>>> getMessages() async {
    final db = await database;
    return await db.query('messages', orderBy: 'timestamp DESC');
  }
}
