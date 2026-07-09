/// Screen and notch geometry for the active macOS display.
class NotchMetrics {
  const NotchMetrics({
    required this.hasNotch,
    required this.screenWidth,
    required this.screenHeight,
    required this.notchWidth,
    required this.menuBarHeight,
  });

  /// Whether the active display has a hardware camera notch.
  final bool hasNotch;

  /// Full width of the active display, in points.
  final double screenWidth;

  /// Full height of the active display, in points.
  final double screenHeight;

  /// Width of the notch itself, in points. `0` when [hasNotch] is false.
  final double notchWidth;

  /// Menu-bar height = `screen.frame.maxY - screen.visibleFrame.maxY`.
  final double menuBarHeight;

  /// A zeroed value used when no display information is available.
  static const empty = NotchMetrics(
    hasNotch: false,
    screenWidth: 0,
    screenHeight: 0,
    notchWidth: 0,
    menuBarHeight: 0,
  );

  factory NotchMetrics.fromMap(Map<Object?, Object?> map) => NotchMetrics(
        hasNotch: map['hasNotch'] as bool? ?? false,
        screenWidth: (map['screenWidth'] as num?)?.toDouble() ?? 0,
        screenHeight: (map['screenHeight'] as num?)?.toDouble() ?? 0,
        notchWidth: (map['notchWidth'] as num?)?.toDouble() ?? 0,
        menuBarHeight: (map['menuBarHeight'] as num?)?.toDouble() ?? 0,
      );

  @override
  String toString() =>
      'NotchMetrics(hasNotch: $hasNotch, screen: ${screenWidth}x$screenHeight, '
      'notchWidth: $notchWidth, menuBarHeight: $menuBarHeight)';
}
