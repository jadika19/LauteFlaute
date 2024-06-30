import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laute_flaute/features/classes/domain/class.dart';
import 'package:laute_flaute/screens/result_screen.dart';
import 'package:laute_flaute/utils/utils.dart';
import 'package:noise_meter/noise_meter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:laute_flaute/features/recordings/domain/recording.dart';
import 'package:laute_flaute/features/recordings/data/recording_repository.dart';

class RecordScreen extends StatefulWidget {
  const RecordScreen(this._class, {super.key});
  final Class _class;

  @override
  State<RecordScreen> createState() => _RecordScreenState(_class);
}

class _RecordScreenState extends State<RecordScreen> {
  _RecordScreenState(this._class);
  final _colorTheme = CustomThemeColors();
  var _class;

  // Noise meter
  StreamSubscription<NoiseReading>? _noiseSubscription;
  NoiseReading? _latestReading;
  NoiseMeter? noiseMeter;
  // Hier Klassenschwellenwert statt den hardgecodeten Wert nehmen.
  int threshold = 60;
  double yellowPercentage = 0.6;
  final recordedTimeOnRed = Stopwatch();
  final recordedTimeOnYellow = Stopwatch();
  final recordedTimeOnGreen = Stopwatch();
  var maxDecibel = 0.0;

  @override
  void initState() {
    start();
    super.initState();
  }

  void onData(NoiseReading noiseReading) {
    setState(() {
      _latestReading = noiseReading;

      if (_latestReading!.maxDecibel > maxDecibel) {
        maxDecibel = _latestReading!.maxDecibel;
      }

      if (noiseReading.meanDecibel > threshold &&
          recordedTimeOnRed.isRunning == false) {
        recordedTimeOnGreen.stop();
        recordedTimeOnYellow.stop();
        recordedTimeOnRed.start();
      } else if (noiseReading.meanDecibel < threshold &&
          noiseReading.maxDecibel > (threshold * yellowPercentage) &&
          recordedTimeOnYellow.isRunning == false) {
        recordedTimeOnRed.stop();
        recordedTimeOnGreen.stop();
        recordedTimeOnYellow.start();
      } else if (noiseReading.meanDecibel < (threshold * yellowPercentage) &&
          recordedTimeOnGreen.isRunning == false) {
        recordedTimeOnRed.stop();
        recordedTimeOnYellow.stop();
        recordedTimeOnGreen.start();
      }
    });
  }

  void onError(Object error) {
    print(error);
    stop();
  }

  Future<bool> checkPermission() async => await Permission.microphone.isGranted;

  Future<void> requestPermission() async =>
      await Permission.microphone.request();

  Future<void> start() async {
    noiseMeter ??= NoiseMeter();
    if (!(await checkPermission())) await requestPermission();
    _noiseSubscription = noiseMeter?.noise.listen(onData, onError: onError);
  }

  void stop() {
    _noiseSubscription?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: null,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Center(
              child: Text(
                'Aufnahme stoppen',
                style: GoogleFonts.aBeeZee(
                  color: _colorTheme.highlightColor,
                  fontSize: 30.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            RawMaterialButton(
              onPressed: () {
                _navigateToResultScreen(context, _class);
              },
              elevation: 2.0,
              fillColor: Colors.red,
              child: Icon(
                Icons.stop,
                color: Colors.white, // Setzt die Farbe des Icons
                size: 35.0, // Setzt die Größe des Icons
              ),
              padding: const EdgeInsets.all(15.0),
              shape: const CircleBorder(),
            ),
          ],
        ),
        backgroundColor: _colorTheme.primaryColor,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(width: 10),
              Container(
                width: MediaQuery.of(context).size.width * 0.5,
                height: MediaQuery.of(context).size.width * 0.5,
                decoration: BoxDecoration(
                  color:
                      getCircleColor(recordedTimeOnRed.isRunning, Colors.red),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                formatDuration(recordedTimeOnRed.elapsed),
                style: GoogleFonts.aBeeZee(
                  color: Colors.red,
                  fontSize: 30.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(width: 10),
              Container(
                width: MediaQuery.of(context).size.width * 0.5,
                height: MediaQuery.of(context).size.width * 0.5,
                decoration: BoxDecoration(
                  color: getCircleColor(
                      recordedTimeOnYellow.isRunning, Colors.yellow),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                formatDuration(recordedTimeOnYellow.elapsed),
                style: GoogleFonts.aBeeZee(
                  color: Colors.yellow,
                  fontSize: 30.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(width: 10),
              Container(
                width: MediaQuery.of(context).size.width * 0.5,
                height: MediaQuery.of(context).size.width * 0.5,
                decoration: BoxDecoration(
                  color: getCircleColor(
                      recordedTimeOnGreen.isRunning, Colors.green),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                formatDuration(recordedTimeOnGreen.elapsed),
                style: GoogleFonts.aBeeZee(
                  color: Colors.green,
                  fontSize: 30.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color getCircleColor(bool isRunning, Color color) {
    if (isRunning) {
      return color;
    } else {
      return Colors.grey;
    }
  }

  String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String minutes = twoDigits(duration.inMinutes.remainder(60));
    String seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  void saveRecording() {
    Recording recording = Recording(
      id: DateTime.now().toString(),
      classId: _class.id,
      recordStartTime: DateTime.now(),
      redTime: recordedTimeOnRed.elapsed,
      yellowTime: recordedTimeOnYellow.elapsed,
      greenTime: recordedTimeOnGreen.elapsed,
      decibelLevel: maxDecibel.toInt(),
    );
    RecordingRepository().insertRecording(recording);
  }

  void _navigateToResultScreen(BuildContext context, classToRecord) {
    stop();
    saveRecording();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(classToRecord),
      ),
    );
  }
}
