// One question in the management list, with edit/delete buttons.
//
// PHASE 0 STUB (owner: M5, real version in task T-50).
// Presentational widget: the buttons only call the given callbacks.
// The confirmation dialog itself is shown by the screen (confirmDialog).

import 'package:flutter/material.dart';

import '../models/level.dart';
import '../models/question.dart';

/// Row showing a question, with edit and delete actions.
class QuestionTile extends StatelessWidget {
  const QuestionTile({
    super.key,
    required this.question,
    required this.onEdit,
    required this.onDelete,
  });

  final Question question;

  /// Called when the edit button is tapped.
  final VoidCallback onEdit;

  /// Called when the delete button is tapped.
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(question.statement),
        subtitle: Text('${question.language} — ${question.level.label}'),
        trailing: Row(
          // Row takes all available width, so keep it compact.
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(icon: const Icon(Icons.edit), onPressed: onEdit),
            IconButton(icon: const Icon(Icons.delete), onPressed: onDelete),
          ],
        ),
      ),
    );
  }
}
