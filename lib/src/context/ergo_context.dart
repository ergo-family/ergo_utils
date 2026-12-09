import 'package:flutter/widgets.dart';

/// Ergo's view of a [BuildContext].
///
/// [ErgoContext] wraps a [BuildContext] and exposes the subset of Flutter's
/// context-bound APIs that every app reads, with short, collision-safe names.
///
/// This class is UI-kit agnostic. It depends only on `package:flutter/widgets.dart`
/// and never imports `material` or `cupertino`. Material-specific helpers
/// (theme, colors, snackbars, dialogs) live in `ergo_material`; Cupertino
/// equivalents live in `ergo_cupertino`.
///
/// Obtain an instance via the [ErgoBuildContextX.ergo] extension:
///
/// ```dart
/// final size = context.ergo.screenSize;
/// final padding = context.ergo.viewPadding;
/// context.ergo.unfocus();
/// ```
///
/// Every getter resolves through the nearest widget of the relevant kind, so
/// the calling widget rebuilds when that inherited value changes. Values are
/// intentionally not cached: caching would freeze the value and break
/// reactivity when, for example, the keyboard opens or the device rotates.
@immutable
class ErgoContext {
  /// Wraps [context]. Prefer [ErgoBuildContextX.ergo] over calling this
  /// constructor directly, except in tests or inside add-on packages.
  const ErgoContext(this.context);

  /// The wrapped [BuildContext].
  ///
  /// Public so that add-on packages (`ergo_material`, `ergo_cupertino`) can
  /// extend [ErgoContext] with their own helpers without re-wrapping the
  /// context. Application code should not need to read this field.
  final BuildContext context;

  // ---------------------------------------------------------------------------
  // Media
  // ---------------------------------------------------------------------------

  /// The nearest [MediaQueryData].
  ///
  /// Replaces `MediaQuery.of(context)`. Prefer the narrower getters
  /// ([screenSize], [viewInsets], [viewPadding], [devicePixelRatio],
  /// [isPortrait], [platformBrightness]) when you only need one field.
  MediaQueryData get mq => MediaQuery.of(context);

  /// The current screen size in logical pixels.
  ///
  /// Replaces `MediaQuery.of(context).size`. Updates automatically when the
  /// window is resized, the device rotates, or the on-screen keyboard changes
  /// the available height.
  Size get screenSize => mq.size;

  /// The current screen width in logical pixels.
  ///
  /// Convenience over `MediaQuery.of(context).size.width`.
  double get screenWidth => mq.size.width;

  /// The current screen height in logical pixels.
  ///
  /// Convenience over `MediaQuery.of(context).size.height`.
  double get screenHeight => mq.size.height;

  /// The parts of the screen obscured by the on-screen keyboard.
  ///
  /// Replaces `MediaQuery.of(context).viewInsets`. A non-zero bottom inset
  /// usually means the keyboard is open.
  EdgeInsets get viewInsets => mq.viewInsets;

  /// The parts of the screen obscured by persistent system UI, such as the
  /// status bar, the notch, and the home indicator.
  ///
  /// Replaces `MediaQuery.of(context).padding`. This is the safe-area inset,
  /// not the keyboard inset.
  EdgeInsets get viewPadding => mq.padding;

  /// Alias for [viewPadding].
  ///
  /// Provides a more intuitive name for the safe-area inset. Useful when
  /// composing layouts that must avoid the notch or status bar.
  EdgeInsets get padding => mq.padding;

  /// The current device pixel ratio.
  ///
  /// Replaces `MediaQuery.of(context).devicePixelRatio`. Use it when
  /// converting between logical and physical pixels.
  double get devicePixelRatio => mq.devicePixelRatio;

  /// Whether the device is currently in portrait orientation.
  ///
  /// Replaces the common
  /// `MediaQuery.of(context).orientation == Orientation.portrait` comparison.
  bool get isPortrait => mq.orientation == Orientation.portrait;

  /// Whether the device is currently in landscape orientation.
  ///
  /// Replaces the common
  /// `MediaQuery.of(context).orientation == Orientation.landscape` comparison.
  bool get isLandscape => mq.orientation == Orientation.landscape;

  /// The ambient platform brightness, either light or dark.
  ///
  /// Replaces `MediaQuery.of(context).platformBrightness`. This is the
  /// operating-system appearance setting, not the application theme's
  /// brightness. Material apps typically read `Theme.of(context).brightness`
  /// instead; that helper lives in `ergo_material`.
  Brightness get brightness => mq.platformBrightness;

  /// Alias for [brightness].
  ///
  /// Some developers prefer the explicit `platformBrightness` name to avoid
  /// confusion with `ThemeData.brightness`. Both return the same OS-level
  /// setting.
  Brightness get platformBrightness => mq.platformBrightness;

  /// Whether the operating system is currently in dark mode.
  ///
  /// Convenience over `MediaQuery.of(context).platformBrightness`.
  bool get platformIsDark => platformBrightness == Brightness.dark;

  /// Whether the operating system is currently in light mode.
  ///
  /// Convenience over `MediaQuery.of(context).platformBrightness`.
  bool get platformIsLight => platformBrightness == Brightness.light;

  /// The ambient text scaler.
  ///
  /// Replaces the deprecated `MediaQuery.of(context).textScaleFactor`. To get
  /// the scalar value for a specific font size, use `textScaler.scale(fontSize)`.
  TextScaler get textScaler => mq.textScaler;

  /// The accessibility features currently enabled, such as bold text or
  /// reduced motion.
  ///
  /// Replaces `MediaQuery.of(context).accessibleNavigation` and the rest of
  /// the individual `MediaQueryData` booleans. Read the returned
  /// [MediaQueryData]'s fields directly when you need one specific flag.
  MediaQueryData get accessibility => mq;

  // ---------------------------------------------------------------------------
  // Directionality and localization
  // ---------------------------------------------------------------------------

  /// The ambient text direction.
  ///
  /// Replaces `Directionality.of(context)`. Commonly used to choose between
  /// leading and trailing icons, or to mirror horizontal layouts.
  TextDirection get textDirection => Directionality.of(context);

  /// Whether the ambient text direction is right-to-left.
  ///
  /// Convenience over `Directionality.of(context) == TextDirection.rtl`.
  bool get isRtl => textDirection == TextDirection.rtl;

  /// Whether the ambient text direction is left-to-right.
  ///
  /// Convenience over `Directionality.of(context) == TextDirection.ltr`.
  bool get isLtr => textDirection == TextDirection.ltr;

  /// The ambient locale.
  ///
  /// Replaces `Localizations.localeOf(context)`. Returns the primary locale
  /// selected by the closest [Localizations] widget, or [Locale]'s default
  /// when none is present.
  Locale get locale => Localizations.localeOf(context);

  // ---------------------------------------------------------------------------
  // Typography
  // ---------------------------------------------------------------------------

  /// The ambient default text style.
  ///
  /// Replaces `DefaultTextStyle.of(context).style`. Text widgets that do not
  /// specify a style inherit this one.
  TextStyle get defaultTextStyle => DefaultTextStyle.of(context).style;

  // ---------------------------------------------------------------------------
  // Focus
  // ---------------------------------------------------------------------------

  /// Removes focus from the current focus scope, typically closing the
  /// on-screen keyboard.
  ///
  /// Replaces `FocusScope.of(context).unfocus()`.
  void unfocus() => FocusScope.of(context).unfocus();

  /// Removes focus, then immediately runs [action].
  ///
  /// Convenience for the common "dismiss the keyboard, then do something"
  /// pattern. The action runs even when no widget currently holds focus.
  void unfocusAndThen(VoidCallback action) {
    unfocus();
    action();
  }
}
