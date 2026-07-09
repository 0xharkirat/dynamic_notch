import 'dynamic_notch_platform_interface.dart';
import 'src/notch_metrics.dart';

export 'src/notch_metrics.dart';

/// A macOS "Dynamic Island" / notch overlay controller for Flutter.
///
/// It raises your Flutter window above the menu bar so it can draw over the
/// camera notch, and reports the notch geometry. You supply the Flutter widgets
/// for the pill and the expanded panel; this package only owns the window.
///
/// Make your window frameless and transparent (e.g. via `window_manager` or
/// native config) for the overlay to look right; otherwise [enable] just moves
/// an ordinary window over the menu bar.
///
/// ```dart
/// final notch = DynamicNotch();
/// final m = await notch.metrics();
/// if (m.hasNotch) await notch.enable();
/// ```
class DynamicNotch {
  /// Raise the window above the menu bar (screen-saver level, all Spaces) and
  /// anchor it top-centre, over the notch.
  Future<void> enable() => DynamicNotchPlatform.instance.enable();

  /// Restore the window to a normal level so the host app can reposition it.
  Future<void> disable() => DynamicNotchPlatform.instance.disable();

  /// Screen and notch geometry for the display the window is on.
  Future<NotchMetrics> metrics() => DynamicNotchPlatform.instance.metrics();
}
