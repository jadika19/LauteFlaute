import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laute_flaute/screens/trials_result_screen.dart';
import 'package:laute_flaute/utils/utils.dart';
import 'package:noise_meter/noise_meter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:laute_flaute/features/recordings/domain/recording.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import 'package:audioplayers/audioplayers.dart';

class TrialRecordScreen extends StatefulWidget {
  const TrialRecordScreen({super.key});

  @override
  State<TrialRecordScreen> createState() => _TrialRecordScreenState();
}

class _TrialRecordScreenState extends State<TrialRecordScreen> {
  _TrialRecordScreenState();
  final _colorTheme = CustomThemeColors();
  double delayUntilWarningSoundInSeconds = 2;
  final AudioPlayer audioPlayer = AudioPlayer();

  StreamSubscription<NoiseReading>? _noiseSubscription;
  NoiseMeter? noiseMeter;
  double threshold = 70;
  double yellowPercentage = 0.9;
  double delayUntilStateChangeInMilliseconds = 1000;
  late double greenToYellowThreshold;
  final elapsedStateTime = Stopwatch();
  final recordedTimeOnRed = Stopwatch();
  final recordedTimeOnYellow = Stopwatch();
  final recordedTimeOnGreen = Stopwatch();
  final _recordStartTime = DateTime.now();
  bool _warningSoundDue = true;
  bool _warningSoundEnabled = false;
  String _warningSound = 'gong';

  @override
  void initState() {
    greenToYellowThreshold = threshold * yellowPercentage;
    loadDelayUntilStateChangeValue();
    loadYellowPercentage();
    loadWarningSoundEnabled();
    loadWarningSoundDelay();
    loadWarningSound();
    loadSoundVolume();
    elapsedStateTime.start();
    start();
    super.initState();
  }

  void onData(NoiseReading noiseReading) {
    if (elapsedStateTime.elapsed.inMilliseconds >
        delayUntilStateChangeInMilliseconds) {
      debugPrint("Decibel: $noiseReading.meanDecibel.toString()");
    }

    setState(() {
      if (noiseReading.meanDecibel > threshold &&
          !recordedTimeOnRed.isRunning &&
          elapsedStateTime.elapsed.inMilliseconds >
              delayUntilStateChangeInMilliseconds) {
        elapsedStateTime.reset();
        recordedTimeOnGreen.stop();
        recordedTimeOnYellow.stop();
        recordedTimeOnRed.start();
      } else if (noiseReading.meanDecibel <= threshold &&
          noiseReading.meanDecibel >= greenToYellowThreshold &&
          !recordedTimeOnYellow.isRunning &&
          elapsedStateTime.elapsed.inMilliseconds >
              delayUntilStateChangeInMilliseconds) {
        _warningSoundDue = true;
        elapsedStateTime.reset();
        recordedTimeOnRed.stop();
        recordedTimeOnGreen.stop();
        recordedTimeOnYellow.start();
      } else if (noiseReading.meanDecibel < greenToYellowThreshold &&
          !recordedTimeOnGreen.isRunning &&
          elapsedStateTime.elapsed.inMilliseconds >
              delayUntilStateChangeInMilliseconds) {
        _warningSoundDue = true;
        elapsedStateTime.reset();
        recordedTimeOnRed.stop();
        recordedTimeOnYellow.stop();
        recordedTimeOnGreen.start();
      }
      if (recordedTimeOnRed.isRunning &&
          elapsedStateTime.elapsed.inSeconds >
              delayUntilWarningSoundInSeconds &&
          _warningSoundEnabled &&
          _warningSoundDue) {
        _warningSoundDue = false;
        playWarningSound();
      }
    });
  }

  void onError(Object error) {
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
    audioPlayer.stop();
    audioPlayer.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    double appBarHeight = screenHeight * 0.08;
    double fontSize = screenHeight * 0.04;
    double buttonSize = screenWidth * 0.15;
    double circleSize = screenHeight * 0.275;
    double maxWidth = screenWidth * 0.55;
    circleSize = min(circleSize, maxWidth);

    return Scaffold(
      appBar: AppBar(
        leading: null,
        automaticallyImplyLeading: false,
        actions: [
          RawMaterialButton(
            onPressed: () {
              buildResults();
            },
            constraints:
                BoxConstraints.tightFor(width: buttonSize, height: buttonSize),
            elevation: 2.0,
            fillColor: Colors.red,
            padding: const EdgeInsets.all(5.0),
            shape: const CircleBorder(),
            child: const Icon(
              Icons.stop,
              color: Colors.white,
              size: 45.0,
            ),
          ),
        ],
        title: Text(
          'Messung beenden',
          style: GoogleFonts.aBeeZee(
            color: _colorTheme.highlightColor,
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        toolbarHeight: appBarHeight,
        backgroundColor: _colorTheme.primaryColor,
      ),
      body: Row(
        children: [
          Column(
            children: [
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(width: 10),
                  Container(
                    width: circleSize,
                    height: circleSize,
                    decoration: BoxDecoration(
                      color: getCircleColor(
                          recordedTimeOnRed.isRunning, Colors.red),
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
                    width: circleSize,
                    height: circleSize,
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
                    width: circleSize,
                    height: circleSize,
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
          Column(
            children: [
              Container(
                padding: const EdgeInsets.all(5.0),
                alignment: Alignment.centerRight,
                child: IconButton(
                  icon: Icon(
                    _warningSoundEnabled ? Icons.volume_up : Icons.volume_off,
                    color: Colors.grey,
                    size: 50.0,
                  ),
                  onPressed: () async {
                    _warningSoundEnabled = !_warningSoundEnabled;
                    final SharedPreferences prefs =
                        await SharedPreferences.getInstance();
                    prefs.setBool('warnton', _warningSoundEnabled);
                    setState(() {});
                  },
                ),
              ),
            ],
          )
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
    String hours = twoDigits(duration.inHours);
    String minutes = twoDigits(duration.inMinutes.remainder(60));
    String seconds = twoDigits(duration.inSeconds.remainder(60));
    if (duration.inHours > 0) {
      return "$hours:$minutes:$seconds";
    } else {
      return "$minutes:$seconds";
    }
  }

  void buildResults() {
    Uuid uuid = const Uuid();
    Recording recording = Recording(
      id: uuid.v4(),
      classId: "probe",
      recordStartTime: _recordStartTime,
      redTime: recordedTimeOnRed.elapsed,
      yellowTime: recordedTimeOnYellow.elapsed,
      greenTime: recordedTimeOnGreen.elapsed,
      decibelLevel: threshold,
    );
    _navigateToTrialResultScreen(context, recording);
  }

 
  void _navigateToTrialResultScreen(BuildContext context, Recording recording) {
  stop();
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => TrialResultScreen(recording),
    ),
  );
}
  
    Future<void> loadDelayUntilStateChangeValue() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final double? delayUntilStateChangeValue =
        prefs.getDouble('changeLightsAfterValue');
    if (delayUntilStateChangeValue != null) {
      setState(() {
        delayUntilStateChangeInMilliseconds = delayUntilStateChangeValue;
      });
    }
  }

  Future<void> loadYellowPercentage() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final double? yellowPercentageValue = prefs.getDouble('yellowPercentage');
    if (yellowPercentageValue != null) {
      setState(() {
        yellowPercentage = yellowPercentageValue;
      });
    }
  }

  Future<void> playWarningSound() async {
    await audioPlayer.play(
      AssetSource('$_warningSound.mp3'),
    );
  }

  Future<void> loadWarningSoundEnabled() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _warningSoundEnabled = prefs.getBool('warnton') ?? false;
    });
  }
  
    Future<void> loadWarningSoundDelay() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final double? delayUntilWarningSoundValue = prefs.getDouble('warntonDelay');
    if (delayUntilWarningSoundValue != null) {
      setState(() {
        delayUntilWarningSoundInSeconds = delayUntilWarningSoundValue;
      });
    }
  }
  
    Future<void> loadWarningSound() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? warningSound = prefs.getString('selectedSoundBite');
    if (warningSound != null) {
      setState(() {
        _warningSound = warningSound;
      });
    }
  }

  Future<void> loadSoundVolume() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final double? soundVolume = prefs.getDouble('soundVolume');
    if (soundVolume != null) {
      audioPlayer.setVolume(soundVolume);
    }
  }


}


