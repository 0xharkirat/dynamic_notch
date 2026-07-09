import Cocoa

/// Raises a window above the menu bar and reads notch geometry.
///
/// Host-agnostic: hand it any `NSWindow` (typically the Flutter view's window).
/// Technique validated against shipping notch apps: a screen-saver-level,
/// all-Spaces window draws over the menu bar / notch.
public final class NotchController {
  public init() {}

  /// Raise `window` above the menu bar (screen-saver level, visible on all
  /// Spaces and over full-screen) and anchor it top-centre, over the notch.
  public func enable(_ window: NSWindow) {
    window.level = .screenSaver
    window.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary]
    if let screen = window.screen ?? NSScreen.main {
      let frame = screen.frame
      let size = window.frame.size
      let x = frame.midX - size.width / 2
      let y = frame.maxY - size.height  // window top at the very top of the screen
      window.setFrame(NSRect(x: x, y: y, width: size.width, height: size.height), display: true)
    }
    window.orderFrontRegardless()
  }

  /// Restore `window` to a normal level and default collection behavior.
  public func disable(_ window: NSWindow) {
    window.level = .normal
    window.collectionBehavior = [.managed]
  }

  /// Screen + notch geometry for the display `window` is on (or the main one).
  /// Keys: `hasNotch`, `screenWidth`, `screenHeight`, `notchWidth`, `menuBarHeight`.
  public func metrics(for window: NSWindow?) -> [String: Any] {
    guard let screen = window?.screen ?? NSScreen.main else {
      return [
        "hasNotch": false, "screenWidth": 0.0, "screenHeight": 0.0,
        "notchWidth": 0.0, "menuBarHeight": 0.0,
      ]
    }
    let frame = screen.frame
    let visible = screen.visibleFrame
    let menuBarHeight = frame.maxY - visible.maxY

    var hasNotch = false
    var notchWidth = 0.0
    if #available(macOS 12.0, *) {
      hasNotch = screen.safeAreaInsets.top > 0
      if hasNotch {
        let left = screen.auxiliaryTopLeftArea?.width ?? 0
        let right = screen.auxiliaryTopRightArea?.width ?? 0
        notchWidth = frame.width - left - right
      }
    }
    return [
      "hasNotch": hasNotch,
      "screenWidth": Double(frame.width),
      "screenHeight": Double(frame.height),
      "notchWidth": Double(notchWidth),
      "menuBarHeight": Double(menuBarHeight),
    ]
  }
}
