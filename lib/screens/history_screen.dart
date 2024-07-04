import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laute_flaute/features/classes/domain/class.dart';
import 'package:laute_flaute/screens/result_screen.dart';
import 'package:laute_flaute/utils/utils.dart';
import 'package:laute_flaute/features/recordings/data/recording_repository.dart';
import 'package:laute_flaute/features/recordings/domain/recording.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen(this._class, {super.key});
  final Class _class;

  @override
  State<HistoryScreen> createState() => _HistoryScreenState(_class);
}

class _HistoryScreenState extends State<HistoryScreen> {
  _HistoryScreenState(this._class);
  final _colorTheme = CustomThemeColors();
  final Class _class;
  late Future<List<Recording>> _recordingsFuture;
  final RecordingRepository _recordingRepository = RecordingRepository();

  @override
  void initState() {
    super.initState();
    _recordingsFuture = _recordingRepository.getRecordingsByClassId(_class.id).
    then((recordings) => recordings.map((map) => Recording.fromMap(map as Map<String, dynamic>)).toList());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'Historie',
            style: GoogleFonts.aBeeZee(
              color: _colorTheme.highlightColor,
              fontSize: 30.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        backgroundColor: _colorTheme.primaryColor,
      ),
      body: FutureBuilder<List<Recording>>(
        future: _recordingsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Fehler: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Keine Aufzeichnungen gefunden'));
          } else {
            final recordings = snapshot.data!;
            return ListView.builder(
              itemCount: recordings.length,
              itemBuilder: (context, index) {
                final recording = recordings[index];
                return GestureDetector(
                  onTap: () {
                  _navigateToResultScreenFromHistory(context, _class, recording);
                },
                  child: Dismissible(
                    key: Key(recording.id),
                    direction: DismissDirection.endToStart,
                    onDismissed: (direction) async {
                      await _recordingRepository.deleteRecordingById(recording.id);
                      setState(() {
                        _recordingsFuture = _recordingRepository.getRecordingsByClassId(_class.id);
                      });
                  
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Aufzeichnung gelöscht'),
                        ),
                      );
                    },
                    background: Container(
                      color: Colors.red,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: const Icon(
                        Icons.delete,
                        color: Colors.white,
                      ),
                    ),
                    child: ListTile(
                      title: Text('Aufzeichnung vom ${recording.recordStartTime}'),
                      subtitle: Text('dB: ${recording.decibelLevel}'),
                      // Weitere Informationen können hier hinzugefügt werden
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}

void _navigateToResultScreenFromHistory(BuildContext context, Class classToRecord, Recording recordingToResult) {
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(classToRecord, recordingToResult),
      ),
    );
  }


