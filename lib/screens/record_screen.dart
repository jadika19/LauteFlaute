import 'dart:async';
import 'dart:ffi';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laute_flaute/features/classes/domain/class.dart';
import 'package:laute_flaute/screens/result_screen.dart';
import 'package:laute_flaute/utils/utils.dart';
import 'package:noise_meter/noise_meter.dart';
import 'package:permission_handler/permission_handler.dart';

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
  double? maxDB;
  double? recordedTimeOver50DB;
  double? recordedTimeUnder50DB;
  String? outputText;

  @override
  void initState() {
    start();
    super.initState();
  }

  void onData(NoiseReading noiseReading) {
    setState(() => _latestReading = noiseReading);
    maxDB = noiseReading.maxDecibel;
    if (noiseReading.maxDecibel > 50) {
      recordedTimeOver50DB = (recordedTimeOver50DB ?? 0) + 0.1;
    } else {
      recordedTimeUnder50DB = (recordedTimeUnder50DB ?? 0) + 0.1;
    }
    setState(() {
      // Hier später die Ausgabe anpassen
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
    print(_latestReading);
    return Scaffold(
      appBar: AppBar(
        leading: null,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Center(
              child: Text(
                'Beenden',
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
              padding: const EdgeInsets.all(15.0),
              shape: const CircleBorder(),
            ),
          ],
        ),
        backgroundColor: _colorTheme.primaryColor,
      ),
      body: Column(
        children: [
          Text(
            'Aktuelle Lautstärke: ${_latestReading?.meanDecibel.toStringAsFixed(2)} dB',
          ),
          Text(
              'Maximale Lautstärke: ${_latestReading?.maxDecibel.toStringAsFixed(2)} dB'),
        ],
      ),
    );
  }

  void _navigateToResultScreen(BuildContext context, classToRecord) {
    stop();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(classToRecord),
      ),
    );
  }
}
