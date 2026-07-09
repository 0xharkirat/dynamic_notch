## 0.0.1

- Initial release (macOS only).
- `DynamicNotch.enable()` raises the Flutter window above the menu bar
  (screen-saver level, all Spaces, over full-screen) and anchors it top-centre.
- `DynamicNotch.disable()` restores a normal window level.
- `DynamicNotch.metrics()` reports notch geometry (`hasNotch`, `notchWidth`,
  `menuBarHeight`, `screenWidth`, `screenHeight`).
