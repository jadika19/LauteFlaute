import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();
  Database? _database;

  factory DatabaseService() {
    return _instance;
  }

  var createClassTableSQL = 'CREATE TABLE class('
      'id TEXT PRIMARY KEY, '
      'name TEXT NOT NULL, '
      'icon TEXT NOT NULL DEFAULT school, '
      'decibelLevel REAL NOT NULL DEFAULT 60'
      ')';

  var createRecordingTableSQL = 'CREATE TABLE recording('
      'id TEXT PRIMARY KEY, '
      'classId TEXT NOT NULL, '
      'recordStartTime TEXT NOT NULL, '
      'redTime INTEGER, '
      'yellowTime INTEGER, '
      'greenTime INTEGER, '
      'decibelLevel REAL NOT NULL DEFAULT 60, '
      'FOREIGN KEY(classId) REFERENCES class(id) ON DELETE CASCADE'
      ')';

  DatabaseService._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;

    // If _database is null, we initialize it here
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    _initAppPreferences();
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'laute_flaute_v3.db');

    return openDatabase(
      path,
      onCreate: (db, version) async {
        // Enable foreign key support
        await db.execute('PRAGMA foreign_keys = ON');

        await db.execute(createClassTableSQL);

        await db.execute(createRecordingTableSQL);
      },
      version: 1,
    );
  }

  Future<void> resetDatabase() async {
    final db = _database;
    await db!.execute('DROP TABLE IF EXISTS recording');
    await db.execute('DROP TABLE IF EXISTS class');

    await db.execute(createClassTableSQL);

    await db.execute(createRecordingTableSQL);
  }

  Future<void> _initAppPreferences() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey('appInitialized')) return;
    prefs.setBool('darkMode', false);
    prefs.setBool('warnton', false);
    prefs.setDouble('yellowPercentage', 0.8);
    prefs.setString('selectedSoundBite', 'gong');
    prefs.setDouble('changeLightsAfterValue', 1000);
    prefs.setDouble('warntonDelay', 2);
    prefs.setDouble('soundVolume', 1);
    prefs.setBool('appInitialized', true);
  }
}
