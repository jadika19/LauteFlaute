import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  Database? _database;

  factory DatabaseService() {
    return _instance;
  }

  DatabaseService._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;

    // If _database is null, we initialize it here
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'laute_flaute_v2.db');

    return openDatabase(
      path,
      onCreate: (db, version) async {
        // Enable foreign key support
        await db.execute('PRAGMA foreign_keys = ON');

        // Create the class table
        await db.execute(
          'CREATE TABLE class('
          'id TEXT PRIMARY KEY, '
          'name TEXT NOT NULL, '
          'icon TEXT NOT NULL DEFAULT school, '
          'decibelLevel INTEGER NOT NULL DEFAULT 0'
          ')',
        );

        // Create the recording table with foreign key constraint
        await db.execute('CREATE TABLE recording('
            'id TEXT PRIMARY KEY, '
            'classId TEXT NOT NULL, '
            'recordStartTime TEXT NOT NULL, '
            'redTime INTEGER, '
            'yellowTime INTEGER, '
            'greenTime INTEGER, '
            'decibelLevel INTEGER NOT NULL DEFAULT 0, '
            'FOREIGN KEY(classId) REFERENCES class(id) ON DELETE CASCADE'
            ')');
      },
      version: 1,
    );
  }
}
