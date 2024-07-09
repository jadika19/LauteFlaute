import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomGridItem extends StatelessWidget {
  const CustomGridItem({
    super.key,
    required Color gridItemBackgroundColor,
    required Color gridItemIconColor,
    required IconData iconData,
    required String gridItemText,
    void Function()? onTap,
     this.textStyle,
  })  : _gridItemBackgroundColor = gridItemBackgroundColor,
        _gridItemIconColor = gridItemIconColor,
        _iconData = iconData,
        _gridItemText = gridItemText,
        _onTab = onTap;

  final Color _gridItemBackgroundColor;
  final Color _gridItemIconColor;
  final IconData _iconData;
  final String _gridItemText;
  final Function()? _onTab;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _onTab,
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
                color: _gridItemBackgroundColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                _iconData,
                size: 60,
                color: _gridItemIconColor,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _gridItemText,
            style: textStyle,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
