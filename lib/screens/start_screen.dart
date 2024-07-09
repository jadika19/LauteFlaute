import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laute_flaute/features/classes/data/class_repository.dart';
import 'package:laute_flaute/features/classes/domain/class.dart';
import 'package:laute_flaute/screens/add_class_dialogue.dart';
import 'package:laute_flaute/screens/class_profile_screen.dart';
import 'package:laute_flaute/screens/settings_screen.dart';
import 'package:laute_flaute/services/route_observer_provider.dart';
import 'package:laute_flaute/utils/icon_map.dart';
import 'package:laute_flaute/utils/utils.dart';
import 'package:laute_flaute/widgets/custom_grid_item.dart';

class StartScreen extends StatefulWidget {
  const StartScreen({super.key});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> with RouteAware {
  static const routeName = "/start_screen";
  final ClassRepository _classRepository = ClassRepository();
  final _colorTheme = CustomThemeColors();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    RouteObserverProvider.routeObserver
        .subscribe(this, ModalRoute.of(context) as PageRoute<dynamic>);
  }

  @override
  void dispose() {
    RouteObserverProvider.routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didPopNext() {
    setState(() {});
  }

  Future<void> _refreshClasses() async {
    setState(() {});
  }

  Future<void> _deleteClass(Class classToDelete) async {
    await _classRepository.deleteClassById(classToDelete.id);
    setState(() {});
  }

  Future<void> _showAddClassDialog() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => const AddClassDialog(),
    );

    if (result == true) {
      setState(() {});
    }
  }

  IconData? getIconDataFromKey(String key) {
    for (var iconMap in iconList) {
      if (iconMap.containsKey(key)) {
        return iconMap[key];
      }
    }
    debugPrint("No icon found for key: $key");
    return Icons.school;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        leading: null,
        automaticallyImplyLeading: false,
        title: Text(
          'Laute Flaute',
          style: GoogleFonts.aBeeZee(
            color: Theme.of(context).appBarTheme.foregroundColor,
            fontSize: 30.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.settings,
              color: Theme.of(context).appBarTheme.iconTheme?.color,
            ),
            onPressed: () {
              _navigateToSettingsScreen();
            },
          ),
        ],
        centerTitle: true,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      ),
      body: Center(
        child: FutureBuilder<List<Class>>(
          future: _classRepository.getAllClasses(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            } else {
              final classes = snapshot.data ?? [];
              return RefreshIndicator(
                onRefresh: _refreshClasses,
                child: GridView.builder(
                  padding: const EdgeInsets.all(16.0),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 1,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: classes.length + 2,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return CustomGridItem(
                        gridItemBackgroundColor: Theme.of(context).colorScheme.secondary,
                        gridItemIconColor: Theme.of(context).colorScheme.surface,
                        iconData: Icons.mic,
                        gridItemText: 'Probe',
                        onTap: _navigateToTrialScreen,
                      );
                    } else if (index == classes.length + 1) {
                      return CustomGridItem(
                          gridItemBackgroundColor: Theme.of(context).colorScheme.secondary,
                          gridItemIconColor: Theme.of(context).colorScheme.surface,
                          iconData: Icons.add,
                          gridItemText: 'Neue Klasse',
                          onTap: _showAddClassDialog);
                    } else {
                      final classToDisplay = classes[index - 1];
                      return GestureDetector(
                        onTap: () {
                          _navigateToClassProfileScreen(classToDisplay);
                        },
                        onLongPress: () {
                          _deleteClassDialogue(context, classToDisplay);
                        },
                        child: Column(
                          children: [
                            Expanded(
                              child: Stack(
                                children: [
                                  Container(
                                    constraints: const BoxConstraints(
                                      minHeight: 100,
                                      minWidth: 100,
                                      maxHeight: 100,
                                      maxWidth: 100,
                                    ),
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: Theme.of(context).colorScheme.primary,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Icon(
                                      getIconDataFromKey(classToDisplay.icon),
                                      size: 60,
                                      color: Theme.of(context).colorScheme.tertiary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            SizedBox(
                              width: 100,
                              child: Text(
                                classToDisplay.name.length > 11
                                    ? '${classToDisplay.name.substring(0, 8)}...'
                                    : classToDisplay.name,
                                style: GoogleFonts.aBeeZee(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                  },
                ),
              );
            }
          },
        ),
      ),
    );
  }

  void _deleteClassDialogue(BuildContext context, Class classToDisplay) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Klasse löschen?',
          style: GoogleFonts.aBeeZee(
            color: _colorTheme.primaryColor,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          'Möchten Sie ${classToDisplay.name} und alle zugehörigen Messungen wirklich löschen?',
          style: GoogleFonts.aBeeZee(),
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _colorTheme.primaryColor,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(8)),
              ),
              padding: const EdgeInsets.all(16),
            ),
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              "Abbrechen",
              style: GoogleFonts.aBeeZee(color: _colorTheme.highlightColor),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _colorTheme.backgroundMutedColor,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(8)),
              ),
              padding: const EdgeInsets.all(16),
            ),
            onPressed: () async {
              await _deleteClass(classToDisplay);
              Navigator.pop(context, true);
            },
            child: Text(
              "Löschen",
              style: GoogleFonts.aBeeZee(color: _colorTheme.primaryColor),
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToTrialScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ClassProfileScreen(),
      ),
    );
  }

  void _navigateToClassProfileScreen(Class classToDisplay) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ClassProfileScreen(classData: classToDisplay),
      ),
    );
  }

  void _navigateToSettingsScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SettingsScreen(routeName, null),
      ),
    );
  }
}
