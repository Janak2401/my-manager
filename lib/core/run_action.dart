import 'package:flutter/material.dart';

/// Runs [action], then shows [message], or an error if it could not be saved.
/// Returns whether it worked.
Future<bool> runAction(
  BuildContext context,
  Future<void> Function() action,
  String message,
) async {
  final messenger = ScaffoldMessenger.of(context);
  try {
    await action();
    messenger.showSnackBar(SnackBar(content: Text(message)));
    return true;
  } catch (_) {
    messenger.showSnackBar(
      const SnackBar(content: Text('Could not save. Try again.')),
    );
    return false;
  }
}
