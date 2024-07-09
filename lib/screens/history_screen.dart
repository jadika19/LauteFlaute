import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laute_flaute/features/classes/domain/class.dart';
import 'package:laute_flaute/screens/result_screen.dart';
import 'package:laute_flaute/utils/utils.dart';
import 'package:laute_flaute/features/recordings/data/recording_repository.dart';
import 'package:laute_flaute/features/recordings/domain/recording.dart';
import 'package:intl/intl.dart';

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
  final RecordingRepository _recordingRepository = RecordingRepository();
  Recording? _lastDeletedRecording;

  static const routeName = "/history_screen";

  @override
  void initState() {
    super.initState();
  }

  String formatDateTime(DateTime dateTime) {
    final DateFormat formatter = DateFormat('yyyy-MM-dd HH:mm');
    return formatter.format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Theme.of(context).appBarTheme.iconTheme?.color,
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          'Historie ${_class.name}',
          style: Theme.of(context).appBarTheme.titleTextStyle,
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      ),
      body: ScrollbarTheme(
        data: ScrollbarThemeData(
          thickness: WidgetStateProperty.all(8.0),
          thumbColor: WidgetStateProperty.all(_colorTheme.primaryColor),
        ),
        child: Scrollbar(
          thickness: 8,
          trackVisibility: true,
          child: FutureBuilder<List<Recording>>(
            future: _recordingRepository.getRecordingsByClassId(_class.id),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Fehler: ${snapshot.error}'));
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(
                    child: Text('Keine Aufzeichnungen gefunden'));
              } else {
                final recordings = snapshot.data!;
                return ListView.builder(
                  itemCount: recordings.length,
                  itemBuilder: (context, index) {
                    final recording = recordings[recordings.length - index - 1];
                    return GestureDetector(
                      onTap: () {
                        _navigateToResultScreenFromHistory(
                            context, _class, recording, routeName);
                      },
                      child: Dismissible(
                        key: Key(recording.id),
                        direction: DismissDirection.endToStart,
                        onDismissed: (direction) async {
                          _lastDeletedRecording = recording;
                          await _recordingRepository
                              .deleteRecordingById(recording.id);
                          setState(() {});

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Column(
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        'Aufzeichnung gelöscht',
                                        style: GoogleFonts.aBeeZee(
                                          color: _colorTheme.primaryColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Icon(
                                        Icons.rotate_left,
                                        color: _colorTheme.primaryColor,
                                      ),
                                      RichText(
                                        text: TextSpan(
                                            style: GoogleFonts.aBeeZee(
                                              color: _colorTheme.primaryColor,
                                            ),
                                            children: <TextSpan>[
                                              TextSpan(
                                                  text: 'Rückgängig machen',
                                                  style: GoogleFonts.aBeeZee(
                                                    color: _colorTheme
                                                        .primaryColor,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  recognizer:
                                                      TapGestureRecognizer()
                                                        ..onTap = () {
                                                          if (_lastDeletedRecording !=
                                                              null) {
                                                            _recordingRepository
                                                                .insertRecording(
                                                                    _lastDeletedRecording
                                                                        as Recording);
                                                          }
                                                          setState(() {
                                                            _lastDeletedRecording =
                                                                null;
                                                          });
                                                        }),
                                            ]),
                                      )
                                    ],
                                  ),
                                ],
                              ),
                              backgroundColor: _colorTheme.backgroundMutedColor,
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
                        child: Container(
                          margin: const EdgeInsets.symmetric(
                              vertical: 4.0, horizontal: 8.0),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.tertiary,
                            border: Border.all(
                                color: Theme.of(context).colorScheme.primary,
                                ),
                            borderRadius: BorderRadius.circular(8.0),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.5),
                                spreadRadius: 2,
                                blurRadius: 5,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: ListTile(
                            title: Text(
                              'Aufzeichnung vom ${formatDateTime(recording.recordStartTime)}',
                              style: Theme.of(context).textTheme.bodySmall
                            ),
                            subtitle:
                                Text(
                                  'dB: ${recording.decibelLevel.toInt()}',
                                  style: Theme.of(context).textTheme.labelSmall,
                                  ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              }
            },
          ),
        ),
      ),
    );
  }
}

void _navigateToResultScreenFromHistory(BuildContext context,
    Class classToRecord, Recording recordingToResult, String routeName) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) =>
          ResultScreen(classToRecord, recordingToResult, routeName),
    ),
  );
}
