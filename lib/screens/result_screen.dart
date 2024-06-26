import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laute_flaute/features/classes/domain/class.dart';
import 'package:laute_flaute/utils/utils.dart';

class ResultScreen extends StatelessWidget {
  ResultScreen(this._class, {super.key});
  final Class _class;
  final _colorTheme = CustomThemeColors();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Center(
            child: Text(
              'Ergebnis',
              style: GoogleFonts.aBeeZee(
                color: _colorTheme.highlightColor,
                fontSize: 30.0,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          backgroundColor: _colorTheme.primaryColor,
        ),
        body: RawMaterialButton(
          onPressed: () {
            _navigateToContextScreen(context, _class);
          },
          elevation: 2.0,
          fillColor: Colors.red,
          padding: const EdgeInsets.all(15.0),
          shape: const CircleBorder(),
        ));
  }

  void _navigateToContextScreen(BuildContext context, Class classToNavigate) {
    Navigator.pop(context);
    Navigator.pop(context);
  }
}
