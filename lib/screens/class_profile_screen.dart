import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laute_flaute/features/classes/data/class_repository.dart';
import 'package:laute_flaute/features/classes/domain/class.dart';
import 'package:laute_flaute/screens/history_screen.dart';
import 'package:laute_flaute/screens/record_screen.dart';
import 'package:laute_flaute/utils/utils.dart';
import 'package:permission_handler/permission_handler.dart';

class ClassProfileScreen extends StatefulWidget {
  const ClassProfileScreen(this._class, {super.key});
  final Class _class;

  @override
  State<ClassProfileScreen> createState() => _ClassProfileScreenState(_class);
}

class _ClassProfileScreenState extends State<ClassProfileScreen> {
  _ClassProfileScreenState(this._class);
  final _colorTheme = CustomThemeColors();
  final _classRepository = ClassRepository();
  final Class _class;

  @override
  void initState() {
    start();
    super.initState();
  }

  Future<bool> checkPermission() async => await Permission.microphone.isGranted;

  Future<void> requestPermission() async =>
      await Permission.microphone.request();

  Future<void> start() async {
    if (!(await checkPermission())) await requestPermission();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Center(
            child: Text(
              _class.name,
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
            RawMaterialButton(
              onPressed: () {
                _navigateToRecordScreen(context, _class);
              },
              elevation: 2.0,
              fillColor: Colors.red,
              padding: const EdgeInsets.all(15.0),
              shape: const CircleBorder(),
            ),
            RawMaterialButton(
              onPressed: () {
                _navigateToHistoryScreen(context, _class);
              },
              elevation: 2.0,
              fillColor: Colors.blue,
              padding: const EdgeInsets.all(15.0),
              shape: const CircleBorder(),
            ),
          ],
        ));
  }

  void _navigateToRecordScreen(BuildContext context, Class classToRecord) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RecordScreen(classToRecord),
      ),
    );
  }

  void _navigateToHistoryScreen(BuildContext context, Class classToNavigate) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HistoryScreen(classToNavigate),
      ),
    );
  }
}
