import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laute_flaute/features/classes/domain/class.dart';
import 'package:laute_flaute/screens/class_profile_screen.dart';
import 'package:laute_flaute/utils/utils.dart';
import 'package:pie_chart/pie_chart.dart';
import '../features/recordings/domain/recording.dart';

class ResultScreen extends StatelessWidget {
  ResultScreen(this._class, this._recording, this.previousScreen, {super.key});

  final Class _class;
  final Recording _recording;
  final String previousScreen;
  final _colorTheme = CustomThemeColors();

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (bool didPop) async {
        if (didPop) {
          return;
        }
        _navigateToContextScreen(context, _class, previousScreen);
      },
      child: Scaffold(
        appBar: AppBar(
          leading: null,
          automaticallyImplyLeading: false,
          title: Text(
            'Ergebnis',
            style: GoogleFonts.aBeeZee(
              color: _colorTheme.highlightColor,
              fontSize: 30.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          actions: [
            Padding(
              padding: const EdgeInsets.fromLTRB(0.0, 0.0, 0.0, 4.0),
              child: RawMaterialButton(
                onPressed: () {
                  _navigateToContextScreen(context, _class, previousScreen);
                },
                elevation: 2.0,
                fillColor: Colors.red,
                padding: const EdgeInsets.all(4.0),
                shape: const CircleBorder(),
                child: const Icon(
                  Icons.close,
                  color: Colors.white,
                  size: 45.0,
                ),
              ),
            ),
          ],
          backgroundColor: _colorTheme.primaryColor,
        ),
        body: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(
            'Total: ${_totalRecordingTime()}',
            style: GoogleFonts.aBeeZee(
              fontSize: 25.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          PieChartResult(_recording),
        ]),
      ),
    );
  }

  void _navigateToContextScreen(
      BuildContext context, Class classToNavigate, String previousScreen) {
    if (previousScreen == "/history_screen") {
      Navigator.pop(context);
    } else if (previousScreen == "/record_screen") {
      Navigator.popUntil(context, ModalRoute.withName("/start_screen"));
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ClassProfileScreen(classData: _class,),
        ),
      );
    }
  }

  String _totalRecordingTime() {
    int totalSeconds = 0;

    if (_recording.redTime != null) {
      totalSeconds += _recording.redTime!.inSeconds;
    }
    if (_recording.yellowTime != null) {
      totalSeconds += _recording.yellowTime!.inSeconds;
    }
    if (_recording.greenTime != null) {
      totalSeconds += _recording.greenTime!.inSeconds;
    }

    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;

    return "$minutes Minuten $seconds Sekunden";
  }
}

class PieChartResult extends StatelessWidget {
  const PieChartResult(this.recording, {super.key});
  final Recording recording;

  String getResultText(Duration? duration, String color) {
    final minutes = duration?.inMinutes ?? 0;
    final seconds = duration != null ? duration.inSeconds % 60 : 0;
    return "$color: $minutes Minuten $seconds Sekunden";
  }

  double getTotalSeconds(Duration? duration) {
    return duration?.inSeconds.toDouble() ?? 0.0;
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, double> dataMap = {
      getResultText(recording.redTime, "Rot"):
          getTotalSeconds(recording.redTime),
      getResultText(recording.yellowTime, "Gelb"):
          getTotalSeconds(recording.yellowTime),
      getResultText(recording.greenTime, "Grün"):
          getTotalSeconds(recording.greenTime),
    };

    final List<Color> colorList = [
      Colors.red,
      Colors.yellow,
      Colors.green,
    ];

    return PieChart(
      dataMap: dataMap,
      animationDuration: const Duration(milliseconds: 800),
      //chartLegendSpacing: 32,
      chartRadius: MediaQuery.of(context).size.width / 1.3,
      colorList: colorList,
      initialAngleInDegree: 270,
      chartType: ChartType.disc,
      ringStrokeWidth: 32,
      legendOptions: const LegendOptions(
        legendPosition: LegendPosition.top,
        showLegends: true,
        legendShape: BoxShape.rectangle,
        legendTextStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
      ),
      chartValuesOptions: const ChartValuesOptions(
          showChartValueBackground: true,
          showChartValues: true,
          showChartValuesInPercentage: true,
          showChartValuesOutside: true,
          decimalPlaces: 1,
          chartValueStyle: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          )),
    );
  }
}
