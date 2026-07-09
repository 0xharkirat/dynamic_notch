import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'dynamic_notch_method_channel.dart';
import 'src/notch_metrics.dart';

abstract class DynamicNotchPlatform extends PlatformInterface {
  /// Constructs a DynamicNotchPlatform.
  DynamicNotchPlatform() : super(token: _token);

  static final Object _token = Object();

  static DynamicNotchPlatform _instance = MethodChannelDynamicNotch();

  /// The default instance of [DynamicNotchPlatform] to use.
  static DynamicNotchPlatform get instance => _instance;

  /// Platform-specific implementations set this when they register themselves.
  static set instance(DynamicNotchPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<void> enable() {
    throw UnimplementedError('enable() has not been implemented.');
  }

  Future<void> disable() {
    throw UnimplementedError('disable() has not been implemented.');
  }

  Future<NotchMetrics> metrics() {
    throw UnimplementedError('metrics() has not been implemented.');
  }
}
