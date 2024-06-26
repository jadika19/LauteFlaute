import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laute_flaute/features/classes/domain/class.dart';
import 'package:laute_flaute/utils/utils.dart';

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
    );
  }
}
