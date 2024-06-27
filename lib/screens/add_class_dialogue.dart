import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laute_flaute/features/classes/data/class_repository.dart';
import 'package:laute_flaute/features/classes/domain/class.dart';
import 'package:laute_flaute/utils/icon_map.dart';
import 'package:laute_flaute/utils/utils.dart';
import 'package:uuid/uuid.dart';

class AddClassDialog extends StatefulWidget {
  const AddClassDialog({super.key});

  @override
  _AddClassDialogState createState() => _AddClassDialogState();
}

class _AddClassDialogState extends State<AddClassDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _iconController = TextEditingController();
  final _themeColors = CustomThemeColors();
  int? _selectedIconIndex;

  final ClassRepository _classRepository = ClassRepository();
  bool _isValid = false;

  @override
  void dispose() {
    _nameController.dispose();
    _iconController.dispose();
    super.dispose();
  }

  void _addClass() async {
    if (_formKey.currentState!.validate()) {
      final name = _nameController.text;
      final icon = _selectedIconIndex ?? 0;

      var uuid = const Uuid();
      final newID = uuid.v4();
      await _classRepository.insertClass(
          Class(id: newID, name: name, icon: icon, decibelLevel: 60));

      Navigator.pop(context, true);
    }
  }

  void _validateForm() {
    setState(() {
      _isValid = _formKey.currentState?.validate() ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          onChanged: _validateForm,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(
              'Neue Klasse hinzufügen',
              style: GoogleFonts.aBeeZee(
                color: _themeColors.primaryColor,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Name',
                hintStyle: GoogleFonts.aBeeZee(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Bitte geben Sie einen Namen ein';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            Text(
              'Symbol auswählen',
              style: GoogleFonts.aBeeZee(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            GridView.builder(
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 1,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: iconMap.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedIconIndex = index;
                    });
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: _selectedIconIndex == index
                            ? _themeColors.primaryColor
                            : Colors.transparent,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      iconMap[index],
                      size: 48,
                      color: _selectedIconIndex == index
                          ? _themeColors.primaryColor
                          : Colors.grey,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                    ),
                    padding: const EdgeInsets.all(16),
                  ),
                  onPressed: () => Navigator.pop(context, false),
                  child: const Icon(
                    Icons.close,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  style: FilledButton.styleFrom(
                    backgroundColor:
                        _isValid ? _themeColors.primaryColor : Colors.grey,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                    ),
                    padding: const EdgeInsets.all(16),
                  ),
                  onPressed: _isValid ? _addClass : null,
                  child: Icon(
                    Icons.check,
                    color:
                        _isValid ? _themeColors.highlightColor : Colors.black,
                  ),
                ),
              ],
            ),
          ]),
        ),
      ),
    );
  }
}
