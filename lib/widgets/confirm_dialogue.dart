import 'package:flutter/material.dart';

class CustomConfirmDialogue {
  CustomConfirmDialogue(this.title, this.content, this.confirmText,
      this.cancelText, this.onConfirm, this.context);
  BuildContext context;
  final String title;
  final String content;
  final String confirmText;
  final String cancelText;
  final Function() onConfirm;

  void buildDialogue() {
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              title: Text(
                title,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              content: Text(
                content,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              actions: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                    ),
                    padding: const EdgeInsets.all(16),
                  ),
                  onPressed: () => Navigator.pop(context, false),
                  child: Text(
                    cancelText,
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.tertiary,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                    ),
                    padding: const EdgeInsets.all(16),
                  ),
                  onPressed: () async {
                    onConfirm();
                    Navigator.pop(context, true);
                  },
                  child: Text(
                    confirmText,
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                ),
              ],
            ));
  }
}
