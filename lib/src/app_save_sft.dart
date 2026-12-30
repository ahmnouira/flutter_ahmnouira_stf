import 'package:flutter/material.dart';

import 'app_stf.dart';

/// Contract for a stateful widget that performs a save action.
///
/// Subclasses provide their own state and visual presentation.
abstract class AppSaveSft extends AppStf {
  /// Callback invoked when the save action is requested.
  final VoidCallback? onSave;

  const AppSaveSft({super.key, required this.onSave});
}
