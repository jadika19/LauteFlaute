import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laute_flaute/utils/utils.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _colorTheme = CustomThemeColors();
  bool _darkMode = false;

  @override
  void initState() {
    super.initState();
    _loadDarkMode();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Center(
            child: Text(
              "Einstellungen",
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
            Flexible(
                child: Row(
              children: [
                Text(
                  "Dark Mode",
                  style: GoogleFonts.aBeeZee(
                      color: _colorTheme.primaryColor,
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold),
                ),
                Switch(
                    value: _darkMode,
                    onChanged: (value) async {
                      value = !value;
                      final SharedPreferences prefs =
                          await SharedPreferences.getInstance();
                      prefs.setBool('darkMode', value);
                      setState(() {
                        _darkMode = value;
                      });
                    }),
              ],
            ))
          ],
        ));
  }

  Future<void> _loadDarkMode() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _darkMode = prefs.getBool('darkMode') ?? false;
    });
  }
}
