import 'package:flutter/widgets.dart';

import 'ergo_context.dart';

/// Ergo's single context accessor.
///
/// ```dart
/// Text('Hi', style: context.ergo.defaultTextStyle)
/// context.ergo.unfocus();
/// ```
///
/// `context.ergo` is the **only** context-bound entry point in the Ergo
/// family. Every other Ergo package that exposes context-bound helpers
/// [ErgoContext] via extension methods — never by defining new
/// `BuildContext` extensions that could collide.
extension ErgoBuildContextX on BuildContext {
  /// Ergo's view of this [BuildContext].
  ErgoContext get ergo => ErgoContext(this);
}
