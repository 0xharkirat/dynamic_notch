import 'package:flutter/material.dart';
import 'package:dynamic_notch/dynamic_notch.dart';

void main() => runApp(const DemoApp());

class DemoApp extends StatefulWidget {
  const DemoApp({super.key});

  @override
  State<DemoApp> createState() => _DemoAppState();
}

class _DemoAppState extends State<DemoApp> {
  final _notch = DynamicNotch();
  NotchMetrics? _metrics;
  bool _enabled = false;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    final m = await _notch.metrics();
    if (mounted) setState(() => _metrics = m);
  }

  Future<void> _toggle() async {
    _enabled ? await _notch.disable() : await _notch.enable();
    if (mounted) setState(() => _enabled = !_enabled);
  }

  @override
  Widget build(BuildContext context) {
    final m = _metrics;
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('dynamic_notch example')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                m == null
                    ? 'Loading metrics...'
                    : 'hasNotch: ${m.hasNotch}\n'
                        'screen: ${m.screenWidth.toStringAsFixed(0)} x ${m.screenHeight.toStringAsFixed(0)}\n'
                        'notchWidth: ${m.notchWidth.toStringAsFixed(0)}\n'
                        'menuBarHeight: ${m.menuBarHeight.toStringAsFixed(0)}',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _toggle,
                child: Text(_enabled ? 'Disable notch' : 'Enable notch (raise over menu bar)'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(onPressed: _refresh, child: const Text('Refresh metrics')),
            ],
          ),
        ),
      ),
    );
  }
}
