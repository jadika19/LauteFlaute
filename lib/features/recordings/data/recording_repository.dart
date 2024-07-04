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
    return [
      for (final {
            'id': id as String,
            'classId': classId as String,
            'recordStartTime': recordStartTime as DateTime,
            'redTime': redTime as Duration?,
            'yellowTime': yellowTime as Duration?,
            'greenTime': greenTime as Duration?,
            'decibelLevel': decibelLevel as double,
          } in recordingMap)
        Recording(
            id: id,
            classId: classId,
            recordStartTime: recordStartTime,
            redTime: redTime,
            yellowTime: yellowTime,
            greenTime: greenTime,
            decibelLevel: decibelLevel),
    ];
  }

  Future<Map<String, dynamic>> getRecordingById(String id) async {
    final db = await _databaseService.database;
    final List<Map<String, Object?>> maps =
        await db.query('recording', where: 'id = ?', whereArgs: [id]);
    return maps.first;
  }

  Future<List<Recording>> getRecordingsByClassId(String id) {
    return getAllRecordings().then((recordings) =>
        recordings.where((recording) => recording.classId == id).toList());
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
