import 'package:flutter/material.dart';
import 'package:laute_flaute/services/route_observer_provider.dart';
import 'package:flutter/services.dart';
import 'package:laute_flaute/utils/utils.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'screens/start_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();

  static _MainAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_MainAppState>()!;
}

class _MainAppState extends State<MainApp> {
  ThemeMode _themeMode = ThemeMode.system;

  @override
  void initState() {
    super.initState();
    determineThemeOnStartUp();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Laute Flaute',
      debugShowCheckedModeBanner: false,
      theme: lightTheme(),
      darkTheme: darkTheme(),
      themeMode: _themeMode,
      home: const StartScreen(),
      navigatorObservers: [RouteObserverProvider.routeObserver],
    );
  }

  void determineThemeOnStartUp() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final bool? darkMode = prefs.getBool('darkMode');
    if (darkMode != null) {
      setState(() {
        _themeMode = darkMode ? ThemeMode.dark : ThemeMode.light;
      });
    }
  }

  void changeTheme(ThemeMode themeMode) {
    setState(() {
      _themeMode = themeMode;
    });
  }
}
