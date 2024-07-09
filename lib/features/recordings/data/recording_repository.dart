import 'package:laute_flaute/features/recordings/domain/recording.dart';
import 'package:laute_flaute/services/database_service.dart';
import 'package:sqflite/sqflite.dart';

class RecordingRepository {
  final DatabaseService _databaseService = DatabaseService();

  Future<void> insertRecording(Recording newRecording) async {
    final db = await _databaseService.database;
    await db.insert('recording', newRecording.toMap(),
        conflictAlgorithm: ConflictAlgorithm.rollback);
  }

  Future<List<Recording>> getAllRecordings() async {
    final db = await _databaseService.database;
    final List<Map<String, Object?>> recordingMap = await db.query('recording');
    return [for (final map in recordingMap) Recording.fromMap(map)];
  }

  Future<Map<String, dynamic>> getRecordingById(String id) async {
    final db = await _databaseService.database;
    final List<Map<String, Object?>> maps =
        await db.query('recording', where: 'id = ?', whereArgs: [id]);
    return maps.first;
  }

  Future<List<Recording>> getRecordingsByClassId(String id) {
    return getAllRecordings().then((recordings) {
      List<Recording> filteredRecordings =
          recordings.where((recording) => recording.classId == id).toList();
      filteredRecordings
          .sort((a, b) => a.recordStartTime.compareTo(b.recordStartTime));
      return filteredRecordings;
    });
  }

  Future<void> updateRecording(Recording updatedRecording) async {
    final db = await _databaseService.database;
    await db.update('recording', updatedRecording.toMap(),
        where: 'id = ?',
        whereArgs: [updatedRecording.id],
        conflictAlgorithm: ConflictAlgorithm.abort);
  }

  Future<void> deleteRecordingById(String id) async {
    final db = await _databaseService.database;
    await db.delete('recording', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> deleteAllRecordingsForClassId(String id) async {
    final db = await _databaseService.database;
    await db.delete('recording', where: 'classId = ?', whereArgs: [id]);
  }

  Future<void> deleteAllRecordings() async {
    final db = await _databaseService.database;
    await db.delete('recording');
  }
}
