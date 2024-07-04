import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laute_flaute/features/classes/domain/class.dart';
import 'package:laute_flaute/utils/utils.dart';
import 'package:pie_chart/pie_chart.dart';

import '../features/recordings/domain/recording.dart';

class ResultScreen extends StatelessWidget {
  ResultScreen(this._class, this._recording, {super.key});

  final Class _class;
  final Recording _recording;
  final _colorTheme = CustomThemeColors();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                _navigateToContextScreen(context, _class);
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
      body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Insgesamt: ${_totalRecordingTime()} Minuten',
              style: GoogleFonts.aBeeZee(
                fontSize: 25.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            PieChartResult(_recording),
          ]
      ),
    );
  }

  void _navigateToContextScreen(BuildContext context, Class classToNavigate) {
    Navigator.pop(context);
    Navigator.pop(context);
  }

  int _totalRecordingTime() {
    int totalMinutes = 0;
    if (_recording.redTime != null) {
      totalMinutes += _recording.redTime!.inMinutes;
    }
    if (_recording.yellowTime != null) {
      totalMinutes += _recording.yellowTime!.inMinutes;
    }
    if (_recording.greenTime != null) {
      totalMinutes += _recording.greenTime!.inMinutes;
    }
    return totalMinutes;
  }
}

class PieChartResult extends StatelessWidget {
  const PieChartResult(this.recording, {super.key});
  final Recording recording;
  //final redResultText = recording.redTime?.inMinutes

  String getResultText(Duration? duration, String color) {
    final durationString = duration?.inMinutes != null ? duration?.inMinutes.toString(): "0";
    return "$color: $durationString Minuten";
  }
  @override
  Widget build(BuildContext context) {

    final Map<String, double> dataMap = {
      getResultText(recording.redTime, "Rot"): recording.redTime?.inMinutes.toDouble() ?? 0,
      getResultText(recording.yellowTime, "Gelb"): recording.yellowTime?.inMinutes.toDouble() ?? 0,
      getResultText(recording.greenTime, "Grün"): recording.greenTime?.inMinutes.toDouble() ?? 0,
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
        legendTextStyle: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20
        ),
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
          )
      ),
    );
  }
}

