import 'package:flutter/widgets.dart';

/// Leaves the current text field, so the keyboard does not come back when a
/// picker or sheet closes.
void closeKeyboard() => FocusManager.instance.primaryFocus?.unfocus();
