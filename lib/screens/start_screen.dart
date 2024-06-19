import 'package:flutter/material.dart';
import 'package:laute_flaute/features/classes/data/class_repository.dart';
import 'package:laute_flaute/features/classes/domain/class.dart';
import 'package:laute_flaute/screens/add_class_screen.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Class Repo Demo'),
      ),
      body: Center(
        child: FutureBuilder<List<Class>>(
          future: _classRepository.getAllClasses(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Text('No classes found');
            } else {
              final classes = snapshot.data!;
              return RefreshIndicator(
                onRefresh: _refreshClasses,
                child: ListView.builder(
                  itemCount: classes.length,
                  itemBuilder: (context, index) {
                    final classToDisplay = classes[index];
                    return ListTile(
                        title: Text(classToDisplay.name),
                        subtitle: Text('Icon: ${classToDisplay.icon}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => _deleteClass(classToDisplay),
                        ));
                  },
                ),
              );
            }
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final addClassResult = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddClassScreen(),
            ),
          );
          if (addClassResult == true) {
            _refreshClasses();
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
