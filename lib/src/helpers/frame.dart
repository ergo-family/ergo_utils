import 'package:flutter/widgets.dart';

/// Runs [callback] after the current frame is fully rendered.
///
/// This is a cleaner alias for `WidgetsBinding.instance.addPostFrameCallback`.
/// It is safe to use inside `initState` or `build` to show dialogs, snackbars,
/// or measure widget sizes before the UI finishes drawing.
///
/// ```dart
/// @override
/// void initState() {
///   super.initState();
///   ergoAfterFrame(() {
///     context.ergo.snackBar('Welcome!');
///   });
/// }
/// ```
void ergoAfterFrame(VoidCallback callback) {
  WidgetsBinding.instance.addPostFrameCallback((_) => callback());
}
