import 'package:flutter/material.dart';
import 'package:laute_flaute/services/route_observer_provider.dart';

import 'screens/start_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Laute Flaute',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const StartScreen(),
      navigatorObservers: [RouteObserverProvider.routeObserver],
    );
  }
}
