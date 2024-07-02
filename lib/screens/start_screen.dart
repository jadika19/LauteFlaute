import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laute_flaute/features/classes/data/class_repository.dart';
import 'package:laute_flaute/features/classes/domain/class.dart';
import 'package:laute_flaute/screens/add_class_dialogue.dart';
import 'package:laute_flaute/screens/class_profile_screen.dart';
import 'package:laute_flaute/utils/icon_map.dart';
import 'package:laute_flaute/utils/utils.dart';

class StartScreen extends StatefulWidget {
  const StartScreen({super.key});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  final ClassRepository _classRepository = ClassRepository();
  final _colorTheme = CustomThemeColors();

  @override
  void initState() {
    super.initState();
    // Uncomment for debugging to delete all classes
    // _classRepository.deleteAllClasses();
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
      appBar: AppBar(
        title: Center(
          child: Text(
            'Laute Flaute',
            style: GoogleFonts.aBeeZee(
              color: _colorTheme.highlightColor,
              fontSize: 30.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        backgroundColor: _colorTheme.primaryColor,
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
                      return GestureDetector(
                        //onTap: TODO: navigate to probe,
                        child: Column(
                          children: [
                            Expanded(
                              child: Container(
                                constraints: const BoxConstraints(
                                  minHeight: 100,
                                  minWidth: 100,
                                  maxHeight: 100,
                                  maxWidth: 100,
                                ),
                                width: double.infinity,
                                height: double.infinity,
                                decoration: BoxDecoration(
                                  color: _colorTheme.primaryColor,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Icon(
                                  Icons.mic,
                                  size: 60,
                                  color: _colorTheme.highlightColor,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Probe',
                              style: GoogleFonts.aBeeZee(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      );
                    } else if (index == classes.length + 1) {
                      return GestureDetector(
                        onTap: _showAddClassDialog,
                        child: Column(
                          children: [
                            Expanded(
                              child: Container(
                                constraints: const BoxConstraints(
                                  minHeight: 100,
                                  minWidth: 100,
                                  maxHeight: 100,
                                  maxWidth: 100,
                                ),
                                width: double.infinity,
                                height: double.infinity,
                                decoration: BoxDecoration(
                                  color: _colorTheme.primaryColor,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Icon(
                                  Icons.add,
                                  size: 60,
                                  color: _colorTheme.highlightColor,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Neue Klasse',
                              style: GoogleFonts.aBeeZee(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      );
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
                                      color: Colors.grey.shade200,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Icon(
                                      getIconDataFromKey(classToDisplay.icon),
                                      size: 60,
                                      color: _colorTheme.primaryColor,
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
              backgroundColor: Colors.white,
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

  void _navigateToClassProfileScreen(Class classToDisplay) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ClassProfileScreen(classToDisplay),
      ),
    );
  }
}
