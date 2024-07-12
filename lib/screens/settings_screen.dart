import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laute_flaute/features/classes/domain/class.dart';
import 'package:laute_flaute/main.dart';
import 'package:laute_flaute/screens/class_profile_screen.dart';
import 'package:laute_flaute/screens/start_screen.dart';
import 'package:laute_flaute/services/database_service.dart';
import 'package:laute_flaute/services/route_observer_provider.dart';
import 'package:laute_flaute/utils/utils.dart';
import 'package:laute_flaute/widgets/confirm_dialogue.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen(this.previousScreen, this._class, {super.key});
  final String previousScreen;
  final Class? _class;

  @override
  State<SettingsScreen> createState() =>
      _SettingsScreenState(previousScreen, _class);
}

class _SettingsScreenState extends State<SettingsScreen> with RouteAware {
  _SettingsScreenState(this.previousScreen, this._class);
  final DatabaseService _databaseService = DatabaseService();

  final AudioPlayer audioPlayer = AudioPlayer();
  final String previousScreen;
  final Class? _class;
  bool _darkMode = false;
  bool _sound = false;
  double _lightsDelaySliderValue = 1;
  double _yellowPercentageSliderValue = 50;
  double _delayUntilWarningSoundInSeconds = 2;
  String _selectedSoundBite = 'gong';
  double _soundVolume = 1.0;

  final List<DropdownMenuItem<String>> _soundBiteOptions = [
    DropdownMenuItem(
      value: 'gong',
      child: Text(
        'Gong',
        style: GoogleFonts.aBeeZee(
          color: CustomThemeColors().primaryColor,
          fontSize: 20.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    DropdownMenuItem(
      value: 'shhh',
      child: Text(
        'Shhh',
        style: GoogleFonts.aBeeZee(
          color: CustomThemeColors().primaryColor,
          fontSize: 20.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    DropdownMenuItem(
      value: 'help',
      child: Text(
        'Hilfe',
        style: GoogleFonts.aBeeZee(
          color: CustomThemeColors().primaryColor,
          fontSize: 20.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    DropdownMenuItem(
      value: 'spring',
      child: Text(
        'Feder',
        style: GoogleFonts.aBeeZee(
          color: CustomThemeColors().primaryColor,
          fontSize: 20.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    DropdownMenuItem(
      value: 'wehee',
      child: Text(
        'Wehee',
        style: GoogleFonts.aBeeZee(
          color: CustomThemeColors().primaryColor,
          fontSize: 20.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    DropdownMenuItem(
      value: 'beep',
      child: Text(
        'Beep',
        style: GoogleFonts.aBeeZee(
          color: CustomThemeColors().primaryColor,
          fontSize: 20.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    DropdownMenuItem(
      value: 'carHorn',
      child: Text(
        'Hupe',
        style: GoogleFonts.aBeeZee(
          color: CustomThemeColors().primaryColor,
          fontSize: 20.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    DropdownMenuItem(
      value: 'evilLaugh',
      child: Text(
        'Lachen',
        style: GoogleFonts.aBeeZee(
          color: CustomThemeColors().primaryColor,
          fontSize: 20.0,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadDarkMode();
    _loadSound();
    _loadChangeLightsSliderValue();
    _loadYellowPercentageSliderValue();
    _loadDelayUntilWarningSoundSliderValue();
    _loadSelectedSoundBite();
    _loadSoundVolume();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    RouteObserverProvider.routeObserver
        .subscribe(this, ModalRoute.of(context) as PageRoute<dynamic>);
  }

  @override
  void dispose() {
    RouteObserverProvider.routeObserver.unsubscribe(this);
    audioPlayer.stop();
    super.dispose();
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
    return PopScope(
      canPop: false,
      onPopInvoked: (bool didPop) async {
        if (didPop) {
          return;
        }
        if (context.mounted) {
          if (previousScreen == '/start_screen') {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const StartScreen(),
              ),
            );
          }
          if (previousScreen == '/class_profile_screen' && _class != null) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => ClassProfileScreen(classData: _class),
              ),
            );
          }
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: Theme.of(context).appBarTheme.iconTheme?.color,
            ),
            onPressed: () {
              if (previousScreen == '/start_screen') {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const StartScreen(),
                  ),
                );
              }
              if (previousScreen == '/class_profile_screen' && _class != null) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ClassProfileScreen(classData: _class),
                  ),
                );
              }
            },
          ),
          title: Text(
            'Einstellungen',
            style: Theme.of(context).appBarTheme.titleTextStyle,
          ),
          centerTitle: true,
        ),
        body: ListView(
          children: [
            Column(
              children: [
                const SizedBox(height: 10),
                Row(
                  children: [
                    const SizedBox(width: 30),
                    Text(
                      "Dark Mode",
                      style: GoogleFonts.aBeeZee(
                        color: Theme.of(context).colorScheme.primary,
                        fontSize: 25.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    Switch(
                      value: _darkMode,
                      activeColor: Theme.of(context).colorScheme.secondary,
                      inactiveTrackColor:
                          Theme.of(context).colorScheme.tertiary,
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
                      },
                    ),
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
                        color: Theme.of(context).colorScheme.primary,
                        fontSize: 25.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    Switch(
                      value: _sound,
                      activeColor: Theme.of(context).colorScheme.secondary,
                      inactiveTrackColor:
                          Theme.of(context).colorScheme.tertiary,
                      thumbIcon: thumbIcon,
                      onChanged: (value) async {
                        final SharedPreferences prefs =
                            await SharedPreferences.getInstance();
                        prefs.setBool('warnton', value);
                        setState(() {
                          _sound = value;
                        });
                      },
                    ),
                    const SizedBox(width: 30),
                  ],
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              'Verzögerung der Ampel',
                              style: GoogleFonts.aBeeZee(
                                color: Theme.of(context).colorScheme.primary,
                                fontSize: 25.0,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Tooltip(
                            triggerMode: TooltipTriggerMode.tap,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Theme.of(context).colorScheme.primary,
                                style: BorderStyle.solid,
                              ),
                              color: Theme.of(context).colorScheme.tertiary,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            preferBelow: true,
                            showDuration: const Duration(milliseconds: 4000),
                            textStyle: GoogleFonts.aBeeZee(
                                color: Theme.of(context).colorScheme.primary,
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold),
                            message:
                                'Ändert die Zeit, die vergehen muss, bis die Ampel die Farbe wechselt',
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Theme.of(context).colorScheme.primary,
                                  width: 2,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(2),
                                child: Icon(
                                  Icons.question_mark,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                      Slider(
                        value: _lightsDelaySliderValue,
                        min: 1,
                        max: 4,
                        divisions: 3,
                        activeColor: Theme.of(context).colorScheme.primary,
                        label: _lightsDelaySliderValue.round().toString(),
                        onChanged: (value) async {
                          final SharedPreferences prefs =
                              await SharedPreferences.getInstance();
                          prefs.setDouble(
                              'changeLightsAfterValue', value * 1000);
                          setState(() {
                            _lightsDelaySliderValue = value;
                          });
                        },
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(
                            '1',
                            style: GoogleFonts.aBeeZee(
                                color: Theme.of(context).colorScheme.primary,
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(width: 1),
                          Text(
                            '2',
                            style: GoogleFonts.aBeeZee(
                              color: Theme.of(context).colorScheme.primary,
                              fontSize: 20.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 1),
                          Text(
                            '3',
                            style: GoogleFonts.aBeeZee(
                              color: Theme.of(context).colorScheme.primary,
                              fontSize: 20.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 1),
                          Text(
                            '4',
                            style: GoogleFonts.aBeeZee(
                              color: Theme.of(context).colorScheme.primary,
                              fontSize: 20.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              'Verzögerung des Tons',
                              style: GoogleFonts.aBeeZee(
                                color: Theme.of(context).colorScheme.primary,
                                fontSize: 25.0,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Tooltip(
                            triggerMode: TooltipTriggerMode.tap,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Theme.of(context).colorScheme.primary,
                                style: BorderStyle.solid,
                              ),
                              color: Theme.of(context).colorScheme.tertiary,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            preferBelow: true,
                            showDuration: const Duration(milliseconds: 4000),
                            textStyle: GoogleFonts.aBeeZee(
                                color: Theme.of(context).colorScheme.primary,
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold),
                            message:
                                'Ändert die Zeit, die in Rot vergehen muss, bis der Warnton ertönt',
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Theme.of(context).colorScheme.primary,
                                  width: 2,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(2),
                                child: Icon(
                                  Icons.question_mark,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                      Slider(
                        value: _delayUntilWarningSoundInSeconds,
                        min: 1,
                        max: 4,
                        divisions: 3,
                        activeColor: Theme.of(context).colorScheme.primary,
                        label:
                            _delayUntilWarningSoundInSeconds.round().toString(),
                        onChanged: (value) async {
                          final SharedPreferences prefs =
                              await SharedPreferences.getInstance();
                          prefs.setDouble('warntonDelay', value);
                          setState(() {
                            _delayUntilWarningSoundInSeconds = value;
                          });
                        },
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(
                            '1',
                            style: GoogleFonts.aBeeZee(
                                color: Theme.of(context).colorScheme.primary,
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(width: 1),
                          Text(
                            '2',
                            style: GoogleFonts.aBeeZee(
                              color: Theme.of(context).colorScheme.primary,
                              fontSize: 20.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 1),
                          Text(
                            '3',
                            style: GoogleFonts.aBeeZee(
                              color: Theme.of(context).colorScheme.primary,
                              fontSize: 20.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 1),
                          Text(
                            '4',
                            style: GoogleFonts.aBeeZee(
                              color: Theme.of(context).colorScheme.primary,
                              fontSize: 20.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              'Anteil der Grünphase',
                              style: GoogleFonts.aBeeZee(
                                color: Theme.of(context).colorScheme.primary,
                                fontSize: 25.0,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Tooltip(
                            triggerMode: TooltipTriggerMode.tap,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Theme.of(context).colorScheme.primary,
                                style: BorderStyle.solid,
                              ),
                              color: Theme.of(context).colorScheme.tertiary,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            preferBelow: true,
                            showDuration: const Duration(milliseconds: 4000),
                            textStyle: GoogleFonts.aBeeZee(
                                color: Theme.of(context).colorScheme.primary,
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold),
                            message:
                                'Der Slider bestimmt den prozentualen Anteil des grünen Bereichs am grün-gelben Bereich',
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Theme.of(context).colorScheme.primary,
                                  width: 2,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(2),
                                child: Icon(
                                  Icons.question_mark,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                      Slider(
                        value: _yellowPercentageSliderValue,
                        min: 50,
                        max: 100,
                        divisions: 5,
                        activeColor: Theme.of(context).colorScheme.primary,
                        label: _yellowPercentageSliderValue.round().toString(),
                        onChanged: (value) async {
                          final SharedPreferences prefs =
                              await SharedPreferences.getInstance();
                          prefs.setDouble('yellowPercentage', value / 100);
                          setState(() {
                            _yellowPercentageSliderValue = value;
                          });
                        },
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(
                            '50',
                            style: GoogleFonts.aBeeZee(
                                color: Theme.of(context).colorScheme.primary,
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 5.0),
                            child: Text(
                              '60',
                              style: GoogleFonts.aBeeZee(
                                color: Theme.of(context).colorScheme.primary,
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 5.0),
                            child: Text(
                              '70',
                              style: GoogleFonts.aBeeZee(
                                color: Theme.of(context).colorScheme.primary,
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 5.0),
                            child: Text(
                              '80',
                              style: GoogleFonts.aBeeZee(
                                color: Theme.of(context).colorScheme.primary,
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 5.0),
                            child: Text(
                              '90',
                              style: GoogleFonts.aBeeZee(
                                color: Theme.of(context).colorScheme.primary,
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Text(
                            '100',
                            style: GoogleFonts.aBeeZee(
                              color: Theme.of(context).colorScheme.primary,
                              fontSize: 20.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Flexible(
                            child: Text(
                              'Warnton auswählen',
                              style: GoogleFonts.aBeeZee(
                                color: Theme.of(context).colorScheme.primary,
                                fontSize: 25.0,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          DropdownButton<String>(
                            value: _selectedSoundBite,
                            hint: Text(
                              'Sound auswählen',
                              style: GoogleFonts.aBeeZee(
                                color: Theme.of(context).colorScheme.primary,
                                fontSize: 25.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            items: _soundBiteOptions,
                            onChanged: (value) async {
                              if (value != null) {
                                final SharedPreferences prefs =
                                    await SharedPreferences.getInstance();
                                await prefs.setString(
                                    'selectedSoundBite', value);
                                setState(() {
                                  _selectedSoundBite = value;
                                });
                                playWarningSound();
                              }
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              'Lautstärke',
                              style: GoogleFonts.aBeeZee(
                                color: Theme.of(context).colorScheme.primary,
                                fontSize: 25.0,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Tooltip(
                            triggerMode: TooltipTriggerMode.tap,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Theme.of(context).colorScheme.primary,
                                style: BorderStyle.solid,
                              ),
                              color: Theme.of(context).colorScheme.tertiary,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            preferBelow: true,
                            showDuration: const Duration(milliseconds: 4000),
                            textStyle: GoogleFonts.aBeeZee(
                                color: Theme.of(context).colorScheme.primary,
                                fontSize: 20.0,
                                fontWeight: FontWeight.bold),
                            message: 'Ändert die Lautstärke des Warntons',
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Theme.of(context).colorScheme.primary,
                                  width: 2,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(2),
                                child: Icon(
                                  Icons.question_mark,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                      Slider(
                        value: _soundVolume,
                        min: 0,
                        max: 1,
                        activeColor: Theme.of(context).colorScheme.primary,
                        label: _soundVolume.toString(),
                        onChanged: (value) async {
                          final SharedPreferences prefs =
                              await SharedPreferences.getInstance();
                          prefs.setDouble('soundVolume', value);
                          setState(() {
                            _soundVolume = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                RawMaterialButton(
                  fillColor: Theme.of(context).colorScheme.tertiary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 50.0,
                    vertical: 10.0,
                  ),
                  onPressed: () => CustomConfirmDialogue(
                    "Zurücksetzen bestätigen",
                    "Alle Einstellungen und Daten gehen verloren!",
                    "Zurücksetzen",
                    "Abbrechen",
                    _resetAppData,
                    context,
                  ).buildDialogue(),
                  child: Text(
                    'App zurücksetzen',
                    style: GoogleFonts.aBeeZee(
                      color: Theme.of(context).colorScheme.primary,
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _resetAppData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.clear();
    await _databaseService.resetDatabase();
    setState(() {
      _darkMode = false;
      _sound = false;
      _lightsDelaySliderValue = 1;
      _yellowPercentageSliderValue = 80;
      _delayUntilWarningSoundInSeconds = 2;
      _selectedSoundBite = 'gong';
      _soundVolume = 1.0;
    });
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

  Future<void> _loadChangeLightsSliderValue() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    var value = prefs.getDouble('changeLightsAfterValue');
    setState(() {
      _lightsDelaySliderValue = value != null ? value / 1000 : 1;
    });
  }

  Future<void> _loadYellowPercentageSliderValue() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    var value = prefs.getDouble('yellowPercentage');
    setState(() {
      _yellowPercentageSliderValue = value != null ? value * 100 : 50;
    });
  }

  Future<void> _loadDelayUntilWarningSoundSliderValue() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    var value = prefs.getDouble('warntonDelay');
    setState(() {
      _delayUntilWarningSoundInSeconds = value ?? 2;
    });
  }

  Future<void> _loadSelectedSoundBite() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _selectedSoundBite = prefs.getString('selectedSoundBite') ?? 'gong';
    });
  }

  Future<void> playWarningSound() async {
    await audioPlayer.play(
      AssetSource('$_selectedSoundBite.mp3'),
      volume: _soundVolume,
    );
  }

  Future<void> _loadSoundVolume() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _soundVolume = prefs.getDouble('soundVolume') ?? 1.0;
    });
  }
}

//sound konfigurieren
//slider für die sound lautstärke
//slider für Zeit in Rot bis Sound 1-5 Sekunden Standard: 2 Sekunden