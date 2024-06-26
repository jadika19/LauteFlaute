import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laute_flaute/features/classes/domain/class.dart';
import 'package:laute_flaute/screens/result_screen.dart';
import 'package:laute_flaute/utils/utils.dart';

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

  @override
  Widget build(BuildContext context) {
    print("Recording");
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
            )
          ],
        ),
        backgroundColor: _colorTheme.primaryColor,
      ),
    );
  }

  void _navigateToResultScreen(BuildContext context, classToRecord) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(classToRecord),
      ),
    );
  }
}
