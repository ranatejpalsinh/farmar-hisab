import 'package:flutter/material.dart';

import '../../domain/entities/season.dart';

/// Confirmation dialog before closing a season.
Future<bool?> showCloseSeasonDialog(
  BuildContext context,
  Season season,
) {
  return showDialog<bool>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text('Close Season'),
        content: Text(
          'Are you sure you want to close "${season.name}"?\n\n'
          'This will lock all data in this season. You can open a new season after closing.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Close Season'),
          ),
        ],
      );
    },
  );
}
