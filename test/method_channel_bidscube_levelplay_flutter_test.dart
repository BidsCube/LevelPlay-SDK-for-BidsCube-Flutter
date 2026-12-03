import 'package:bidscube_levelplay_flutter/bidscube_levelplay_flutter.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('bidscube_levelplay_flutter');

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('missing plugin does not throw and reports uninitialized', () async {
    expect(await BidscubeLevelPlayFlutter.isInitialized(), isFalse);
    expect(await BidscubeLevelPlayFlutter.getUserId(), isNull);
    expect(
      await BidscubeLevelPlayFlutter.getVideoFullscreenPolicy(),
      LevelPlayVideoFullscreenPolicy.auto,
    );
    expect(await BidscubeLevelPlayFlutter.getNativeSdkVersion(), 'unknown');
    await BidscubeLevelPlayFlutter.initialize();
  });

  test('initialize forwards config and reads versions', () async {
    final calls = <MethodCall>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      switch (call.method) {
        case 'initialize':
          return null;
        case 'isInitialized':
          return true;
        case 'getUserId':
          return 'user-123';
        case 'getNativeSdkVersion':
          return '1.2.13';
        case 'getAdapterVersion':
          return '1.2.13';
        default:
          return null;
      }
    });

    await BidscubeLevelPlayFlutter.initialize(
      config: const BidscubeLevelPlayConfig(userId: 'user-123'),
    );

    expect(calls.single.method, 'initialize');
    expect((calls.single.arguments as Map)['userId'], 'user-123');
    expect(await BidscubeLevelPlayFlutter.isInitialized(), isTrue);
    expect(await BidscubeLevelPlayFlutter.getUserId(), 'user-123');
    expect(await BidscubeLevelPlayFlutter.getNativeSdkVersion(), '1.2.13');
    expect(await BidscubeLevelPlayFlutter.getAdapterVersion(), '1.2.13');
  });

  test('PlatformException from native becomes StateError', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
      throw PlatformException(code: 'init_failed', message: 'boom');
    });

    expect(
      () => BidscubeLevelPlayFlutter.initialize(),
      throwsA(
        isA<StateError>().having((error) => error.message, 'message', 'boom'),
      ),
    );
  });
}
