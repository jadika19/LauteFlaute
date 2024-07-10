import 'dart:async';

import 'package:flutter/material.dart';
import 'package:laute_flaute/features/classes/data/class_repository.dart';
import 'package:laute_flaute/features/classes/domain/class.dart';
import 'package:laute_flaute/screens/history_screen.dart';
import 'package:laute_flaute/screens/record_screen.dart';
import 'package:laute_flaute/screens/settings_screen.dart';
import 'package:laute_flaute/screens/start_screen.dart';
import 'package:laute_flaute/services/route_observer_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:noise_meter/noise_meter.dart';

class ClassProfileScreen extends StatefulWidget {
  const ClassProfileScreen({this.classData, super.key});
  final Class? classData;

  @override
  State<ClassProfileScreen> createState() =>
      _ClassProfileScreenState(classData);
}

class _ClassProfileScreenState extends State<ClassProfileScreen>
    with RouteAware {
  _ClassProfileScreenState(this._class);
  static const routeName = "/class_profile_screen";
  final _classRepository = ClassRepository();
  Class? _class;
  double _currentSliderValue = 0.0;
  bool _soundIsEnabled = false;
  double _yellowPercentage = 0.8;
  StreamSubscription<NoiseReading>? _noiseSubscription;
  NoiseMeter? noiseMeter;
  double? _currentDecibel;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    RouteObserverProvider.routeObserver
        .subscribe(this, ModalRoute.of(context) as PageRoute<dynamic>);
  }

  @override
  void dispose() {
    _noiseSubscription?.cancel();
    RouteObserverProvider.routeObserver.unsubscribe(this);
    super.dispose();
  }

  void ifClassIsNullCreateProbemessungClass() {
    _class ??= const Class(
        id: '0000', name: 'Probemessung', icon: 'school', decibelLevel: 60);
  }

  @override
  void initState() {
    ifClassIsNullCreateProbemessungClass();
    _currentSliderValue = _class!.decibelLevel;
    loadSoundPreference();
    loadYellowPercentage();
    start();
    super.initState();
  }

  Future<bool> checkPermission() async => await Permission.microphone.isGranted;

  Future<void> requestPermission() async =>
      await Permission.microphone.request();

  Future<void> start() async {
    noiseMeter ??= NoiseMeter();
    if (!(await checkPermission())) await requestPermission();
    _noiseSubscription =
        noiseMeter?.noise.listen(updateCurrentDecibel, onError: onError);
  }

  void updateCurrentDecibel(NoiseReading? noiseReading) {
    if (noiseReading == null) return;
    setState(() {
      _currentDecibel = noiseReading.meanDecibel;
    });
  }

  void onError(Object error) {
    _noiseSubscription?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (bool didPop) async {
        if (didPop) {
          return;
        }
        final bool shouldPop = await _onBackPressed();
        if (context.mounted && shouldPop) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const StartScreen(),
            ),
          );
        }
      },
      child: Scaffold(
          backgroundColor: Theme.of(context).primaryColor,
          appBar: AppBar(
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: Theme.of(context).appBarTheme.iconTheme?.color,
              ),
              onPressed: () async {
                await _onBackPressed();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const StartScreen(),
                  ),
                );
              },
            ),
            title: Text(
              _class!.name,
              style: Theme.of(context).appBarTheme.titleTextStyle,
            ),
            actions: [
              IconButton(
                icon: Icon(
                  Icons.settings,
                  color: Theme.of(context).appBarTheme.iconTheme?.color,
                ),
                onPressed: () {
                  _navigateToSettingsScreen();
                },
              ),
            ],
            centerTitle: true,
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          ),
          body: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (_class!.name != 'Probemessung')
                    Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(15.0),
                          alignment: Alignment.centerLeft,
                          child: RawMaterialButton(
                              onPressed: () {
                                _navigateToHistoryScreen(context, _class);
                              },
                              elevation: 2.0,
                              fillColor: Theme.of(context).colorScheme.tertiary,
                              padding: const EdgeInsets.all(15.0),
                              shape: const CircleBorder(),
                              child: Icon(
                                Icons.history,
                                size: 50.0,
                                color: Theme.of(context).colorScheme.primary,
                              )),
                        ),
                        Text('Historie',
                            style: Theme.of(context).textTheme.bodySmall),
                      ],
                    ),
                  const Spacer(),
                  Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(15.0),
                        alignment: Alignment.centerRight,
                        child: IconButton(
                          icon: Icon(
                            _soundIsEnabled
                                ? Icons.volume_up
                                : Icons.volume_off,
                            color: Theme.of(context).colorScheme.primary,
                            size: 50.0,
                          ),
                          onPressed: () async {
                            _soundIsEnabled = !_soundIsEnabled;
                            final SharedPreferences prefs =
                                await SharedPreferences.getInstance();
                            prefs.setBool('warnton', _soundIsEnabled);
                            setState(() {});
                          },
                        ),
                      ),
                      const SizedBox(height: 15.0),
                    ],
                  ),
                ],
              ),
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      const SizedBox(height: 40.0),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: Text(
                          'Aktueller Dezibelwert: ${_currentDecibel?.toStringAsFixed(0)} dB',
                          style: const TextStyle(
                            fontSize: 18.0,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 20.0),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            trackShape: CustomColoredSliderTrackShape(
                                _yellowPercentage, context),
                            trackHeight: 17.0,
                            thumbColor: Colors.grey[400],
                            thumbShape: const RoundSliderThumbShape(
                              enabledThumbRadius: 20.0,
                              pressedElevation: 5,
                            ),
                          ),
                          child: Slider(
                            value: _currentSliderValue,
                            onChanged: (value) {
                              setState(() {
                                _currentSliderValue = value;
                              });
                            },
                            min: 0,
                            max: 90,
                          ),
                        ),
                      ),
                      Text(
                        '${_currentSliderValue.round()} db',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ),
              Column(
                children: [
                  RawMaterialButton(
                    onPressed: () {
                      _navigateToRecordScreen(context, _class);
                    },
                    elevation: 2.0,
                    fillColor: Theme.of(context).colorScheme.primary,
                    padding: const EdgeInsets.all(15.0),
                    shape: const CircleBorder(),
                    child: Icon(
                      Icons.mic,
                      size: 50.0,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                  ),
                  const SizedBox(height: 10.0),
                  Text(
                    'Messung starten',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 40.0),
                ],
              ),
            ],
          )),
    );
  }

  void _navigateToRecordScreen(BuildContext context, Class? classToRecord) {
    final updatedClass = updateDezibelLevelForClass(classToRecord);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RecordScreen(updatedClass),
      ),
    );
  }

  Future<bool> _onBackPressed() async {
    updateDezibelLevelForClass(_class);
    return true;
  }

  Class updateDezibelLevelForClass(Class? classToRecord) {
    if (classToRecord != null &&
        classToRecord.decibelLevel == _currentSliderValue) {
      return classToRecord;
    }
    if (classToRecord!.name == 'Probemessung') {
      return Class(
          decibelLevel: _currentSliderValue,
          id: classToRecord.id,
          name: classToRecord.name,
          icon: classToRecord.icon);
    }

    final updatedClass = Class(
        decibelLevel: _currentSliderValue,
        id: classToRecord.id,
        name: classToRecord.name,
        icon: classToRecord.icon);

    _classRepository.updateClass(updatedClass);
    return updatedClass;
  }

  void _navigateToHistoryScreen(BuildContext context, Class? classToNavigate) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HistoryScreen(classToNavigate!),
      ),
    );
  }

  Future<void> loadSoundPreference() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _soundIsEnabled = prefs.getBool('warnton') ?? false;
    });
  }

  Future<void> loadYellowPercentage() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _yellowPercentage = prefs.getDouble('yellowPercentage') ?? 0.8;
    });
  }

  void _navigateToSettingsScreen() {
    final updatedClass = updateDezibelLevelForClass(_class);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SettingsScreen(routeName, updatedClass),
      ),
    );
  }
}

class CustomColoredSliderTrackShape extends SliderTrackShape {
  CustomColoredSliderTrackShape(this._yellowPercentage, this.context);
  final double _yellowPercentage;
  final BuildContext context;

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required Offset thumbCenter,
    Offset? secondaryOffset,
    bool? isEnabled,
    bool? isDiscrete,
    required TextDirection textDirection,
  }) {
    final Paint borderPaint = Paint()
      ..color = Theme.of(this.context).colorScheme.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8;
    final double trackWidth = parentBox.size.width;
    final double trackHeight = sliderTheme.trackHeight ?? 4.0;

    final Paint activePaint = Paint()
      ..color = Colors.green
      ..style = PaintingStyle.fill;

    final Paint inactivePaint = Paint()
      ..color = Colors.red
      ..style = PaintingStyle.fill;

    final Paint inBetweenPaint = Paint()
      ..color = Colors.yellow
      ..style = PaintingStyle.fill;

    final double adjustedThumbCenter = textDirection == TextDirection.ltr
        ? thumbCenter.dx - offset.dx
        : trackWidth - (thumbCenter.dx - offset.dx);
    final double greenSegmentEnd = adjustedThumbCenter * _yellowPercentage;
    final double yellowSegmentEnd = adjustedThumbCenter;

    final Radius trackRadius = Radius.circular(trackHeight / 2);
    const Radius zeroRadius = Radius.circular(0);

    // Draw the track outline
    context.canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          offset.dx,
          offset.dy + (parentBox.size.height - trackHeight) / 2,
          trackWidth,
          trackHeight,
        ),
        trackRadius,
      ),
      borderPaint,
    );

    // Draw the active track segment with rounded left edge and rectangular right edge
    context.canvas.drawRRect(
      RRect.fromLTRBAndCorners(
        offset.dx,
        offset.dy + (parentBox.size.height - trackHeight) / 2,
        offset.dx + greenSegmentEnd,
        offset.dy + (parentBox.size.height + trackHeight) / 2,
        topLeft: trackRadius,
        bottomLeft: trackRadius,
        topRight: zeroRadius,
        bottomRight: zeroRadius,
      ),
      activePaint,
    );

    // Draw the in-between track segment as a rectangle
    if (yellowSegmentEnd > greenSegmentEnd) {
      context.canvas.drawRect(
        Rect.fromLTWH(
          offset.dx + greenSegmentEnd,
          offset.dy + (parentBox.size.height - trackHeight) / 2,
          yellowSegmentEnd - greenSegmentEnd,
          trackHeight,
        ),
        inBetweenPaint,
      );
    }

    // Draw the inactive track segment with rectangular left edge and rounded right edge
    context.canvas.drawRRect(
      RRect.fromLTRBAndCorners(
        offset.dx + yellowSegmentEnd,
        offset.dy + (parentBox.size.height - trackHeight) / 2,
        offset.dx + trackWidth,
        offset.dy + (parentBox.size.height + trackHeight) / 2,
        topLeft: zeroRadius,
        bottomLeft: zeroRadius,
        topRight: trackRadius,
        bottomRight: trackRadius,
      ),
      inactivePaint,
    );
  }

  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final double trackHeight = sliderTheme.trackHeight ?? 4.0;
    final double trackTop =
        offset.dy + (parentBox.size.height - trackHeight) / 2;
    return Rect.fromLTWH(
        offset.dx, trackTop, parentBox.size.width, trackHeight);
  }
}
