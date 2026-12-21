import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/device_hinge.dart';
import 'package:moonfin/util/platform_detection.dart';

const _channel = MethodChannel('com.moonfin/hinge');

Future<void> _nativeSends(String status) {
  return TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .handlePlatformMessage(
        _channel.name,
        _channel.codec.encodeMethodCall(MethodCall('statusChanged', status)),
        (_) {},
      );
}

Future<double?> _foldY(WidgetTester tester, Size size) async {
  double? fold;
  await tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(size: size),
      child: Builder(
        builder: (context) {
          fold = DeviceHinge.laptopFoldY(context);
          return const SizedBox.shrink();
        },
      ),
    ),
  );
  return fold;
}

class _Probe extends StatefulWidget {
  const _Probe(this.log);

  final List<String> log;

  @override
  State<_Probe> createState() => _ProbeState();
}

class _ProbeState extends State<_Probe> with HingeAware {
  @override
  void didChangeHinge() => widget.log.add('hinge');

  @override
  Widget build(BuildContext context) {
    widget.log.add('build ${DeviceHinge.status.value.name}');
    return const SizedBox.shrink();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() {
    DeviceHinge.debugReset();
    DeviceHinge.debugStatus = HingeStatus.unknown;
    DeviceHinge.debugVerticalBar = null;
    DeviceHinge.debugTopBar = null;
    debugDefaultTargetPlatformOverride = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_channel, null);
  });

  test('takes the status the runner holds, then each change', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          _channel,
          (call) async => call.method == 'getStatus' ? 'fullyOpen' : null,
        );

    DeviceHinge.init();
    await Future<void>.delayed(Duration.zero);
    expect(DeviceHinge.status.value, HingeStatus.fullyOpen);

    await _nativeSends('partiallyOpen');
    expect(DeviceHinge.status.value, HingeStatus.partiallyOpen);

    // A name this build doesn't know is no reason to keep the last posture.
    await _nativeSends('sideways');
    expect(DeviceHinge.status.value, HingeStatus.unknown);
  });

  testWidgets('finds the fold only half open and upright', (tester) async {
    const upright = Size(669, 951);
    const onItsSide = Size(951, 669);

    DeviceHinge.debugStatus = HingeStatus.partiallyOpen;
    expect(await _foldY(tester, upright), 475.5);
    expect(await _foldY(tester, onItsSide), isNull);

    DeviceHinge.debugStatus = HingeStatus.fullyOpen;
    expect(await _foldY(tester, upright), isNull);
  });

  testWidgets('tells the state about a change before it rebuilds', (
    tester,
  ) async {
    final log = <String>[];
    await tester.pumpWidget(_Probe(log));
    DeviceHinge.debugStatus = HingeStatus.partiallyOpen;
    await tester.pump();
    expect(log, ['build unknown', 'hinge', 'build partiallyOpen']);

    await tester.pumpWidget(const SizedBox.shrink());
    DeviceHinge.debugStatus = HingeStatus.closed;
    expect(log, hasLength(3));
  });

  test('a closed folding phone is not a tablet sized screen', () {
    expect(PlatformDetection.hasTabletSizedScreen(const Size(466, 678)), false);
    expect(PlatformDetection.hasTabletSizedScreen(const Size(678, 466)), false);
    expect(PlatformDetection.hasTabletSizedScreen(const Size(669, 951)), true);
    expect(PlatformDetection.hasTabletSizedScreen(const Size(951, 669)), true);
  });

  test('reads the top bar the runner sends', () {
    expect(VerticalBar.topBarFromMap({'edge': 'none'}), isNull);
    expect(
      VerticalBar.topBarFromMap({
        'edge': 'none',
        'topBar': [0, 24, 560, 72],
      }),
      const Rect.fromLTRB(0, 24, 560, 72),
    );
  });

  test('reads the status bar column the runner sends', () {
    expect(VerticalBar.fromMap({'edge': 'none'}), isNull);
    expect(VerticalBar.fromMap({'edge': 'right'}), isNull);
    expect(
      VerticalBar.fromMap({
        'edge': 'right',
        'items': [613, 120, 661, 400],
      }),
      const VerticalBar(
        edge: VerticalBarEdge.right,
        items: Rect.fromLTRB(613, 120, 661, 400),
      ),
    );
  });

  test('takes the column and top band the runner pushes and holds', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          _channel,
          (call) async => call.method == 'getVerticalBar'
              ? {
                  'edge': 'right',
                  'items': [613, 120, 661, 400],
                }
              : null,
        );

    DeviceHinge.init();
    await Future<void>.delayed(Duration.zero);
    expect(
      DeviceHinge.verticalBar.value?.items,
      const Rect.fromLTRB(613, 120, 661, 400),
    );

    await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .handlePlatformMessage(
          _channel.name,
          _channel.codec.encodeMethodCall(
            const MethodCall('verticalBarChanged', {
              'edge': 'none',
              'topBar': [0, 24, 560, 72],
            }),
          ),
          (_) {},
        );
    expect(DeviceHinge.verticalBar.value, isNull);
    expect(DeviceHinge.topBar.value, const Rect.fromLTRB(0, 24, 560, 72));
  });

  testWidgets('offers the column wherever the system shows one', (
    tester,
  ) async {
    Rect? slot;
    Future<Rect?> slotFor(EdgeInsets padding) async {
      await tester.pumpWidget(
        MediaQuery(
          data: MediaQueryData(
            size: const Size(669, 951),
            viewPadding: padding,
          ),
          child: Builder(
            builder: (context) {
              slot = DeviceHinge.verticalBarSlot(context);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      return slot;
    }

    const items = Rect.fromLTRB(613, 120, 661, 400);
    expect(await slotFor(EdgeInsets.zero), isNull);
    DeviceHinge.debugVerticalBar = const VerticalBar(
      edge: VerticalBarEdge.right,
      items: items,
    );
    expect(await slotFor(EdgeInsets.zero), items);
  });

  test('disables the column until the last owner lets it go', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    final sent = <Object?>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_channel, (call) async {
          if (call.method == 'setVerticalBarBehavior') {
            sent.add(call.arguments);
          }
          return null;
        });
    final a = Object(), b = Object();

    const off = VerticalBarBehavior.disabled;
    const on = VerticalBarBehavior.automatic;
    DeviceHinge.setVerticalBarBehavior(a, off);
    DeviceHinge.setVerticalBarBehavior(b, off);
    DeviceHinge.setVerticalBarBehavior(a, on);
    DeviceHinge.setVerticalBarBehavior(a, on);
    DeviceHinge.setVerticalBarBehavior(b, on);
    await Future<void>.delayed(Duration.zero);

    expect(sent, ['disabled', 'automatic']);
  });

  testWidgets('gives a preview below NoVerticalBar no column', (tester) async {
    DeviceHinge.debugVerticalBar = const VerticalBar(
      edge: VerticalBarEdge.right,
      items: Rect.fromLTRB(613, 120, 661, 400),
    );
    Rect? slot = Rect.zero;
    await tester.pumpWidget(
      NoVerticalBar(
        child: Builder(
          builder: (context) {
            slot = DeviceHinge.verticalBarSlot(context);
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    expect(slot, isNull);
  });
}
