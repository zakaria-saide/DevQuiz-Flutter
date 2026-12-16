// One possible answer in the quiz screen.
//
// PHASE 0 STUB (owner: M3, real version in task T-32).
// Presentational widget: [selected] only changes the icon,
// the tap is reported to the parent through onTap.

import 'package:flutter/material.dart';

/// Tappable answer row. Shows a filled circle when selected.
class OptionTile extends StatelessWidget {
  const OptionTile({
    super.key,
    required this.text,
    required this.selected,
    required this.onTap,
  });

  /// The answer text.
  final String text;

  /// True when the student has chosen this answer.
  final bool selected;

  /// Called when the student taps this answer.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        // Filled circle = chosen, empty circle = not chosen.
        leading: Icon(
          selected ? Icons.radio_button_checked : Icons.radio_button_off,
        ),
        title: Text(text),
      ),
    );
  }
}
