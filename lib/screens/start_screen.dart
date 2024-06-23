import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laute_flaute/features/classes/data/class_repository.dart';
import 'package:laute_flaute/features/classes/domain/class.dart';
import 'package:laute_flaute/screens/add_class_dialogue.dart';

class StartScreen extends StatefulWidget {
  const StartScreen({super.key});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  final ClassRepository _classRepository = ClassRepository();

  @override
  void initState() {
    super.initState();
    //remove comments for debugging to delete all classes
    //_classRepository.deleteAllClasses();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'Laute Flaute',
            style: GoogleFonts.aBeeZee(
              color: Colors.amberAccent,
              fontSize: 30.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 17, 48, 101),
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
                  itemCount: classes.length + 1, // +1 wegen Add-Button
                  itemBuilder: (context, index) {
                    if (index == classes.length) {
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
                                  color: const Color.fromARGB(255, 17, 48, 101),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Icon(
                                  Icons.add,
                                  size: 60,
                                  color: Colors.amberAccent,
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
                      final classToDisplay = classes[index];
                      return GestureDetector(
                        onLongPress: () => _deleteClass(classToDisplay),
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
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Icon(
                                  Icons.apps,
                                  size: 60,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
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
}
