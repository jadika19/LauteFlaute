import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laute_flaute/main.dart';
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
  bool _sound = false;

  @override
  void initState() {
    super.initState();
    _loadDarkMode();
    _loadSound();
  }

  final WidgetStateProperty<Icon?> thumbIcon =
      WidgetStateProperty.resolveWith<Icon?>(
    (Set<WidgetState> states) {
      if (states.contains(WidgetState.selected)) {
        return const Icon(Icons.check);
      }
      return const Icon(Icons.close);
    },
  );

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
            const SizedBox(height: 10),
            Row(
              children: [
                const SizedBox(width: 30),
                Text(
                  "Dark Mode",
                  style: GoogleFonts.aBeeZee(
                      color: _colorTheme.primaryColor,
                      fontSize: 25.0,
                      fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Switch(
                    value: _darkMode,
                    activeColor: _colorTheme.highlightColor,
                    thumbIcon: thumbIcon,
                    onChanged: (value) async {
                      final SharedPreferences prefs =
                          await SharedPreferences.getInstance();
                      prefs.setBool('darkMode', value);
                      if (!value) {
                        MainApp.of(context).changeTheme(ThemeMode.light);
                      } else {
                        MainApp.of(context).changeTheme(ThemeMode.dark);
                      }
                      setState(() {
                        _darkMode = value;
                      });
                    }),
                const SizedBox(width: 30),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const SizedBox(width: 30),
                Text(
                  "Warnton",
                  style: GoogleFonts.aBeeZee(
                      color: _colorTheme.primaryColor,
                      fontSize: 25.0,
                      fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Switch(
                    value: _sound,
                    activeColor: _colorTheme.highlightColor,
                    thumbIcon: thumbIcon,
                    onChanged: (value) async {
                      final SharedPreferences prefs =
                          await SharedPreferences.getInstance();
                      prefs.setBool('warnton', value);
                      setState(() {
                        _sound = value;
                      });
                    }),
                const SizedBox(width: 30),
              ],
            ),
          ],
        ));
  }

  Future<void> _loadDarkMode() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _darkMode = prefs.getBool('darkMode') ?? false;
    });
  }

  Future<void> _loadSound() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _sound = prefs.getBool('warnton') ?? false;
    });
  }
}
