# dynamic_notch

A macOS "Dynamic Island" / notch overlay for Flutter.

Raise your Flutter window above the menu bar so it can draw over the MacBook camera notch, read the notch geometry, and bring your own Flutter widgets for the pill and expanded panel.
`dynamic_notch` only owns the window; the UI is yours.

macOS only.

## Why

`window_manager`'s always-on-top tops out at the `.floating` window level, which is *below* the menu bar, so it cannot overlap the notch.
`dynamic_notch` raises the window to the screen-saver level (above the menu bar) with all-Spaces / full-screen collection behavior - the technique shipping notch apps use.

## Install

```yaml
dependencies:
  dynamic_notch:
    git: https://github.com/0xharkirat/dynamic_notch
```

(or a `path:` dependency during development).

## Usage

Make your window frameless and transparent first (e.g. with `window_manager`), then:

```dart
import 'package:dynamic_notch/dynamic_notch.dart';

final notch = DynamicNotch();

final m = await notch.metrics();
// m.hasNotch, m.notchWidth, m.menuBarHeight, m.screenWidth, m.screenHeight

await notch.enable();   // raise above the menu bar, anchor top-centre over the notch
await notch.disable();  // restore a normal window level
```

### Notch geometry

`metrics()` returns a `NotchMetrics`:

| field | meaning |
| --- | --- |
| `hasNotch` | display has a hardware notch (macOS 12+) |
| `notchWidth` | width of the notch, `0` when none |
| `menuBarHeight` | `frame.maxY - visibleFrame.maxY` |
| `screenWidth` / `screenHeight` | active display size |

## How it works

- Window level `.screenSaver` draws above the menu bar.
- `collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary]` keeps it across Spaces and over full-screen apps.
- Notch size from `NSScreen.safeAreaInsets` + `auxiliaryTopLeftArea` / `auxiliaryTopRightArea`.

## Limitations

- macOS only.
- If your app also uses `window_manager` with `setAlwaysOnTop(true)`, turn it off before `enable()` so the elevated level holds - `window_manager` re-asserts `.floating`.
- You bring the window transparency and the animated pill / panel content.

## License

MIT
