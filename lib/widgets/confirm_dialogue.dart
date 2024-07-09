import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:laute_flaute/utils/utils.dart';

class CustomConfirmDialogue {
  CustomConfirmDialogue(this.title, this.content, this.confirmText,
      this.cancelText, this.onConfirm, this.context);
  BuildContext context;
  final String title;
  final String content;
  final String confirmText;
  final String cancelText;
  final Function() onConfirm;

  final _colorTheme = CustomThemeColors();

  void buildDialogue() {
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              title: Text(
                title,
                style: GoogleFonts.aBeeZee(
                  color: _colorTheme.primaryColor,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: Text(
                content,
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
                    cancelText,
                    style:
                        GoogleFonts.aBeeZee(color: _colorTheme.highlightColor),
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
                    onConfirm();
                    Navigator.pop(context, true);
                  },
                  child: Text(
                    confirmText,
                    style: GoogleFonts.aBeeZee(color: _colorTheme.primaryColor),
                  ),
                ),
              ],
            ));
  }
}
