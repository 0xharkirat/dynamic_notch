import 'package:flutter_test/flutter_test.dart';
import 'package:dynamic_notch/dynamic_notch.dart';
import 'package:dynamic_notch/dynamic_notch_platform_interface.dart';
import 'package:dynamic_notch/dynamic_notch_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockDynamicNotchPlatform
    with MockPlatformInterfaceMixin
    implements DynamicNotchPlatform {
  bool enabled = false;

  @override
  Future<void> enable() async => enabled = true;

  @override
  Future<void> disable() async => enabled = false;

  @override
  Future<NotchMetrics> metrics() async => const NotchMetrics(
        hasNotch: true,
        screenWidth: 1512,
        screenHeight: 982,
        notchWidth: 200,
        menuBarHeight: 37,
      );
}

void main() {
  final initial = DynamicNotchPlatform.instance;

  test('default instance is the method-channel implementation', () {
    expect(initial, isA<MethodChannelDynamicNotch>());
  });

  test('enable / disable / metrics delegate to the platform', () async {
    final mock = MockDynamicNotchPlatform();
    DynamicNotchPlatform.instance = mock;
    final notch = DynamicNotch();

    await notch.enable();
    expect(mock.enabled, isTrue);

    await notch.disable();
    expect(mock.enabled, isFalse);

    final m = await notch.metrics();
    expect(m.hasNotch, isTrue);
    expect(m.notchWidth, 200);
    expect(m.menuBarHeight, 37);
  });
}
