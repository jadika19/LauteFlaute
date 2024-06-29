import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laute_flaute/features/classes/domain/class.dart';
import 'package:laute_flaute/utils/utils.dart';
import 'package:pie_chart/pie_chart.dart';

class ResultScreen extends StatelessWidget {
  ResultScreen(this._class, {super.key});

  final Class _class;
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
          IconButton(
            color: Colors.white,
            icon: Icon(Icons.close),
            onPressed: () {
              _navigateToContextScreen(context, _class);
            },
          ),
        ],
        backgroundColor: _colorTheme.primaryColor,
      ),
      body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Insgesamt: 60 Minuten',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            PieChartResult(),
          ]
      ),
    );
  }

  void _navigateToContextScreen(BuildContext context, Class classToNavigate) {
    Navigator.pop(context);
    Navigator.pop(context);
  }
}

class PieChartResult extends StatelessWidget {
  final Map<String, double> dataMap = {
    "5 Minuten": 5,
    "15 Minuten": 15,
    "40 Minuten": 40,
  };

  final List<Color> colorList = [
    Colors.red,
    Colors.yellow,
    Colors.green,
  ];

  @override
  Widget build(BuildContext context) {
    return PieChart(
      dataMap: dataMap,
      animationDuration: const Duration(milliseconds: 800),
      //chartLegendSpacing: 32,
      chartRadius: MediaQuery.of(context).size.width / 1.3,
      colorList: colorList,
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