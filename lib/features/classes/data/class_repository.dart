import 'package:laute_flaute/features/classes/domain/class.dart';
import 'package:laute_flaute/services/database_service.dart';
import 'package:sqflite/sqflite.dart';

class ClassRepository {
  final DatabaseService _databaseService = DatabaseService();

  Future<void> insertClass(Class newClass) async {
    final db = await _databaseService.database;
    await db.insert('class', newClass.toMap(),
        conflictAlgorithm: ConflictAlgorithm.rollback);
  }

  Future<List<Class>> getAllClasses() async {
    final db = await _databaseService.database;
    final List<Map<String, Object?>> classMap = await db.query('class');
    return [
      for (final {
            'id': id as String,
            'name': name as String,
            'icon': icon as String,
            'decibelLevel': decibelLevel as double,
          } in classMap)
        Class(id: id, name: name, icon: icon, decibelLevel: decibelLevel),
    ];
  }

  Future<Map<String, dynamic>> getClassById(String id) async {
    final db = await _databaseService.database;
    final List<Map<String, Object?>> maps =
        await db.query('class', where: 'id = ?', whereArgs: [id]);
    return maps.first;
  }

  Future<void> updateClass(Class updatedClass) async {
    final db = await _databaseService.database;
    await db.update('class', updatedClass.toMap(),
        where: 'id = ?',
        whereArgs: [updatedClass.id],
        conflictAlgorithm: ConflictAlgorithm.abort);
  }

  Future<void> deleteClassById(String id) async {
    final db = await _databaseService.database;
    await db.delete('class', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> deleteAllClasses() async {
    final db = await _databaseService.database;
    await db.delete('class');
  }
}
