import 'package:flutter/material.dart';
import 'package:laute_flaute/features/classes/data/class_repository.dart';
import 'package:laute_flaute/features/classes/domain/class.dart';
import 'package:laute_flaute/utils/icon_map.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter_iconpicker/flutter_iconpicker.dart';

class AddClassDialog extends StatefulWidget {
  const AddClassDialog({super.key});

  @override
  _AddClassDialogState createState() => _AddClassDialogState();
}

class _AddClassDialogState extends State<AddClassDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _iconController = TextEditingController();

  final ClassRepository _classRepository = ClassRepository();
  bool _isValid = false;

  Icon? _icon;
  String? _iconKey;

  _pickIcon() async {
    IconData? iconData = await showIconPicker(
      context,
      iconPackModes: [IconPack.custom],
      customIconPack: {
        for (var iconMap in iconList) iconMap.keys.first: iconMap.values.first
      },
      showTooltips: true,
      iconColor: Theme.of(context).colorScheme.primary,
      searchHintText: 'Icon suchen',
      title:
          Text('Icon auswählen', style: Theme.of(context).textTheme.bodyLarge),
      noResultsText: 'Keine Icons gefunden für: ',
      closeChild: Text(
        'Zurück',
        style: Theme.of(context).textTheme.labelMedium,
      ),
    );
    _icon = Icon(iconData);
    if (iconData == null) {
      _icon = const Icon(Icons.school);
      _iconKey = 'schule';
    } else {
      _iconKey = iconList
          .firstWhere((element) => element.values.first == iconData)
          .keys
          .first;
    }

    setState(() {});
  }

  @override
  void dispose() {
    _nameController.dispose();
    _iconController.dispose();
    super.dispose();
  }

  void _addClass() async {
    if (_formKey.currentState!.validate()) {
      final name = _nameController.text;

      var uuid = const Uuid();
      final newID = uuid.v4();
      await _classRepository.insertClass(Class(
          id: newID, name: name, icon: _iconKey ?? 'schule', decibelLevel: 60));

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
      backgroundColor: Theme.of(context).primaryColor,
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
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                ElevatedButton(
                    onPressed: _pickIcon,
                    style: ElevatedButton.styleFrom(
                      iconColor: Theme.of(context).colorScheme.primary,
                      backgroundColor: Theme.of(context).colorScheme.tertiary,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                      ),
                      padding: const EdgeInsets.all(16),
                    ),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child: _icon ?? const Icon(Icons.school),
                    )),
                const SizedBox(width: 8),
                Flexible(
                  child: TextFormField(
                    style: Theme.of(context).textTheme.bodyMedium,
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Klassenname',
                      labelStyle: Theme.of(context).textTheme.labelSmall,
                      alignLabelWithHint: true,
                      errorStyle: Theme.of(context).textTheme.labelLarge,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Bitte geben Sie einen Namen ein';
                      }
                      if (value == 'Probemessung') {
                        return 'Wählen Sie einen anderen Namen aus.';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: _isValid
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).colorScheme.tertiary,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                    ),
                    padding: const EdgeInsets.all(16),
                  ),
                  onPressed: _isValid ? _addClass : null,
                  child: Icon(
                    Icons.check,
                    color: _isValid
                        ? Theme.of(context).colorScheme.secondary
                        : Colors.black,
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
