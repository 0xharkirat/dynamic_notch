import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'dynamic_notch_platform_interface.dart';
import 'src/notch_metrics.dart';

/// The default [DynamicNotchPlatform] implementation, over a method channel.
class MethodChannelDynamicNotch extends DynamicNotchPlatform {
  /// The method channel used to talk to the macOS plugin.
  @visibleForTesting
  final methodChannel = const MethodChannel('dynamic_notch');

  @override
  Future<void> enable() => methodChannel.invokeMethod<void>('enable');

  @override
  Future<void> disable() => methodChannel.invokeMethod<void>('disable');

  @override
  Future<NotchMetrics> metrics() async {
    final map = await methodChannel.invokeMapMethod<Object?, Object?>('metrics');
    return map == null ? NotchMetrics.empty : NotchMetrics.fromMap(map);
  }
}
