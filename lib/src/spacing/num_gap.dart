import 'package:flutter/widgets.dart';

/// Extensions on [num] for creating unscaled spacing widgets.
///
/// These helpers produce fixed logical-pixel sizes. They do not scale with the
/// screen size. If you are using `ergo_responsive`, you almost certainly want
/// the scaled `.vGap` and `.hGap` from that package instead.
///
/// ```dart
/// Column(
///   children: [
///     Text('A'),
///     16.vGapErgo,   // ← 16 logical pixels, always
///     Text('B'),
///   ],
/// )
/// ```
extension ErgoNumGapX on num {
  /// A vertical [SizedBox] of this many logical pixels.
  ///
  /// ```dart
  /// 16.vGapErgo;  // SizedBox(height: 16)
  /// ```
  SizedBox get vGapErgo => SizedBox(height: toDouble());

  /// A horizontal [SizedBox] of this many logical pixels.
  ///
  /// ```dart
  /// 8.hGapErgo;  // SizedBox(width: 8)
  /// ```
  SizedBox get hGapErgo => SizedBox(width: toDouble());
}
