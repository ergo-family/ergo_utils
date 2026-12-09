import 'dart:async';

import 'package:ergo_utils/ergo_utils.dart';
import 'package:flutter/widgets.dart';

/// Ergo effects: native, UI-kit-agnostic floating UI (snacks, dialogs, sheets).
///
/// These are extensions on [ErgoContext], not on [BuildContext]. Access them
/// via `context.ergo.*`:
///
/// ```dart
/// context.ergo.snackBar('Saved');
/// final ok = await context.ergo.confirm(
///   builder: (ctx) => GestureDetector(
///     onTap: () => Navigator.pop(ctx, true),
///     child: const Text('OK'),
///   ),
/// );
/// ```
///
/// The UI produced by these helpers is **unstyled**. They use only
/// `flutter/widgets` primitives (`Overlay` and `showGeneralDialog`), so no
/// `ScaffoldMessenger`, `SnackBar`, `AlertDialog`, or `showModalBottomSheet`
/// is required. Style the returned widgets however your design system wants.
extension ErgoEffectsX on ErgoContext {
  // ---------------------------------------------------------------------------
  // Snackbars (Overlay-based)
  // ---------------------------------------------------------------------------

  /// Displays a floating widget at the bottom of the screen that disappears
  /// after [duration].
  void snack(
    WidgetBuilder builder, {
    Duration duration = const Duration(seconds: 3),
    Alignment alignment = Alignment.bottomCenter,
  }) {
    final overlay = Overlay.of(context);
    late OverlayEntry entry;

    entry = OverlayEntry(
      builder: (ctx) => Positioned(
        bottom: alignment == Alignment.bottomCenter ? 32.0 : null,
        top: alignment == Alignment.topCenter ? 32.0 : null,
        left: 0,
        right: 0,
        child: SafeArea(child: Center(child: builder(ctx))),
      ),
    );

    overlay.insert(entry);

    Timer(duration, () {
      if (entry.mounted) entry.remove();
    });
  }

  /// Convenience wrapper over [snack] for plain text messages.
  void snackBar(
    String message, {
    Duration duration = const Duration(seconds: 3),
    TextStyle? style,
    Color? backgroundColor,
  }) {
    snack(
      (_) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: backgroundColor ?? const Color(0xCC000000),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          message,
          style:
              style ?? const TextStyle(color: Color(0xFFFFFFFF), fontSize: 14),
        ),
      ),
      duration: duration,
    );
  }

  /// Convenience wrapper over [snackBar] for error messages.
  void snackError(
    String message, {
    Duration duration = const Duration(seconds: 3),
    TextStyle? style,
    Color? backgroundColor,
  }) {
    snackBar(
      message,
      duration: duration,
      style: style,
      backgroundColor: backgroundColor ?? const Color(0xCCB00020),
    );
  }

  // ---------------------------------------------------------------------------
  // Dialogs & Sheets (showGeneralDialog)
  // ---------------------------------------------------------------------------

  /// Shows a generic dialog and returns the value passed to
  /// `Navigator.pop(context, value)`.
  Future<T?> dialog<T>({
    required WidgetBuilder builder,
    bool barrierDismissible = true,
    Color barrierColor = const Color(0x80000000),
    Duration transitionDuration = const Duration(milliseconds: 200),
  }) {
    return showGeneralDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierLabel: 'Dialog',
      barrierColor: barrierColor,
      transitionDuration: transitionDuration,
      pageBuilder: (ctx, _, _) => builder(ctx),
      transitionBuilder: (ctx, anim1, _, child) {
        return FadeTransition(
          opacity: anim1,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.95, end: 1.0).animate(anim1),
            child: child,
          ),
        );
      },
    );
  }

  /// Shows a confirmation dialog. Returns `true` if the caller pops with
  /// `true`, `false` otherwise (including barrier dismissals).
  Future<bool> confirm({
    required WidgetBuilder builder,
    bool barrierDismissible = true,
  }) async {
    final result = await dialog<bool>(
      builder: builder,
      barrierDismissible: barrierDismissible,
    );
    return result ?? false;
  }

  /// Shows a modal bottom sheet with a slide-up transition.
  Future<T?> sheet<T>({
    required WidgetBuilder builder,
    bool isScrollControlled = false,
    Color barrierColor = const Color(0x80000000),
  }) {
    return showGeneralDialog<T>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Bottom Sheet',
      barrierColor: barrierColor,
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (ctx, _, _) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight:
                  MediaQuery.of(ctx).size.height *
                  (isScrollControlled ? 0.9 : 0.5),
            ),
            child: builder(ctx),
          ),
        );
      },
      transitionBuilder: (ctx, anim1, _, child) {
        final offset = Tween<Offset>(
          begin: const Offset(0, 1),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: anim1, curve: Curves.easeOutQuart));
        return SlideTransition(position: offset, child: child);
      },
    );
  }

  // ---------------------------------------------------------------------------
  // Async handling
  // ---------------------------------------------------------------------------

  /// Runs [action], showing a snackbar on success and on failure.
  Future<T?> runWithSnack<T>(
    Future<T> Function() action, {
    WidgetBuilder? onSuccess,
    Widget Function(BuildContext, Object)? onError,
    Duration successDuration = const Duration(seconds: 3),
    Duration errorDuration = const Duration(seconds: 3),
  }) async {
    try {
      final result = await action();
      if (onSuccess != null && context.mounted) {
        snack(onSuccess, duration: successDuration);
      }
      return result;
    } catch (e) {
      if (onError != null && context.mounted) {
        snack((ctx) => onError(ctx, e), duration: errorDuration);
      }
      return null;
    }
  }
}
