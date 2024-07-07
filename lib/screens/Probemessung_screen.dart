import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laute_flaute/screens/trials_record_screen.dart';
import 'package:laute_flaute/utils/utils.dart';
import 'package:permission_handler/permission_handler.dart';

class ProbemessungScreen extends StatefulWidget {

 
  @override
  State<ProbemessungScreen> createState() => _ProbemessungScreenState();
}

class _ProbemessungScreenState extends State<ProbemessungScreen>{
  final _colorTheme = CustomThemeColors();
  double _currentSliderValue = 70.0;
  bool isSoundEnabled = true;

  Future<bool> checkPermission() async => await Permission.microphone.isGranted;

  Future<void> requestPermission() async =>
      await Permission.microphone.request();

  Future<void> start() async {
    if (!(await checkPermission())) await requestPermission();
  }

  

@override
void initState() {
  super.initState();
  start(); // Ensure permissions are requested on widget initialization
}
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (bool didPop) async {
        if (didPop) {
          return;
        }
        //final bool shouldPop = await _onBackPressed();
        if (context.mounted /*&& shouldPop*/) {
          Navigator.pop(context);
        }
      },
      child: Scaffold(
          appBar: AppBar(
            title: Center(
              child: Text(
                "Probemessung",
                style: GoogleFonts.aBeeZee(
                  color: _colorTheme.highlightColor,
                  fontSize: 30.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            backgroundColor: _colorTheme.primaryColor,
          ),
          body: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [                 
                  Container(
                    child: IconButton(
                      icon: Icon(
                        isSoundEnabled ? Icons.volume_up : Icons.volume_off, 
                        color: Colors.grey,
                        size: 50.0,
                      ),
                      onPressed: () {
                        setState(() {
                          isSoundEnabled = !isSoundEnabled; 
                          //TODO: Implement logic to enable/disable sound
                          if (isSoundEnabled) {
                          } else {
                          }
                        }
                        );
                      },
                    ), 
                  ),
                ],
              ),
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal:
                                20.0), 
                        child: SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            trackShape: CustomColoredSliderTrackShape(),
                            trackHeight: 17.0,
                            thumbColor: Colors.grey[400]!,
                            thumbShape: const RoundSliderThumbShape(
                                enabledThumbRadius: 20.0),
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
                        style: Theme.of(context)
                            .textTheme
                            .headlineLarge, 
                      ),
                    ],
                  ),
                ),
              ),
              RawMaterialButton(
                onPressed: () {
                  _navigateToTrialRecordScreen(context);
                },
                elevation: 2.0,
                fillColor: Colors.red,
                padding: const EdgeInsets.all(15.0),
                shape: const CircleBorder(),
                child: const Icon(
                  Icons.mic,
                  size: 50.0,
                  color: Colors.white,
                ),
              ),
            ],
          )),
    );
  }
  

}

void _navigateToTrialRecordScreen (BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TrialRecordScreen(),
      ),
    );
}

class CustomColoredSliderTrackShape extends SliderTrackShape {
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
      ..color = Colors.black // Couleur de la bordure
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1; // Épaisseur de la bordure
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

    final double greenSegmentEnd = adjustedThumbCenter * 0.7;
    final double yellowSegmentEnd = adjustedThumbCenter;

    context.canvas.drawRect(
        Rect.fromLTWH(
            offset.dx,
            offset.dy + (parentBox.size.height - trackHeight) / 2,
            trackWidth,
            trackHeight),
        borderPaint);

    context.canvas.drawRect(
        Rect.fromLTWH(
            offset.dx,
            offset.dy + (parentBox.size.height - trackHeight) / 2,
            greenSegmentEnd,
            trackHeight),
        activePaint);

    if (yellowSegmentEnd > greenSegmentEnd) {
      context.canvas.drawRect(
          Rect.fromLTWH(
              offset.dx + greenSegmentEnd,
              offset.dy + (parentBox.size.height - trackHeight) / 2,
              yellowSegmentEnd - greenSegmentEnd,
              trackHeight),
          inBetweenPaint);
    }

    context.canvas.drawRect(
        Rect.fromLTWH(
            offset.dx + yellowSegmentEnd,
            offset.dy + (parentBox.size.height - trackHeight) / 2,
            trackWidth - yellowSegmentEnd,
            trackHeight),
        inactivePaint);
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
