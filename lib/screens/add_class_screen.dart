import 'package:flutter/material.dart';
import 'package:laute_flaute/features/classes/data/class_repository.dart';
import 'package:laute_flaute/features/classes/domain/class.dart';
import 'package:uuid/uuid.dart';

class AddClassScreen extends StatefulWidget {
  const AddClassScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _AddClassScreenState createState() => _AddClassScreenState();
}

class _AddClassScreenState extends State<AddClassScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _iconController = TextEditingController();

  final ClassRepository _dogRepository = ClassRepository();

  @override
  void dispose() {
    _nameController.dispose();
    _iconController.dispose();
    super.dispose();
  }

  void _addClass() async {
    if (_formKey.currentState!.validate()) {
      final name = _nameController.text;
      final icon = int.tryParse(_iconController.text) ?? 0;

      // Insert the new class into the database
      var uuid = const Uuid();
      final newID = uuid.v4();
      await _dogRepository
          .insertClass(Class(id: newID, name: name, icon: icon));

      // Go back to the previous screen
      // ignore: use_build_context_synchronously
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Class'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a name';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _iconController,
                decoration: const InputDecoration(labelText: 'Icon'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an icon';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _addClass,
                child: const Text('Add Class'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
