import 'package:flutter/services.dart';

import 'bidscube_levelplay_config.dart';
import 'bidscube_levelplay_flutter_platform_interface.dart';

class MethodChannelBidscubeLevelPlayFlutter
    extends BidscubeLevelPlayFlutterPlatform {
  static const MethodChannel _channel =
      MethodChannel('bidscube_levelplay_flutter');

  @override
  Future<void> initialize(BidscubeLevelPlayConfig config) async {
    await _invoke<void>('initialize', config.toMap());
  }

  @override
  Future<void> setUserId(String? userId) async {
    await _invoke<void>('setUserId', {'userId': userId});
  }

  @override
  Future<String?> getUserId() async {
    return _invoke<String>('getUserId');
  }

  @override
  Future<bool> isInitialized() async {
    final value = await _invoke<bool>('isInitialized');
    return value ?? false;
  }

  @override
  Future<void> cleanup() async {
    await _invoke<void>('cleanup');
  }

  @override
  Future<void> setVideoFullscreenPolicy(
    LevelPlayVideoFullscreenPolicy policy,
  ) async {
    await _invoke<void>('setVideoFullscreenPolicy', {
      'policy': policy.stableString,
    });
  }

  @override
  Future<LevelPlayVideoFullscreenPolicy> getVideoFullscreenPolicy() async {
    final value = await _invoke<String>('getVideoFullscreenPolicy');
    return LevelPlayVideoFullscreenPolicyX.fromStableString(value);
  }

  @override
  Future<String> getNativeSdkVersion() async {
    final version = await _invoke<String>('getNativeSdkVersion');
    return version ?? 'unknown';
  }

  @override
  Future<String> getAdapterVersion() async {
    final version = await _invoke<String>('getAdapterVersion');
    return version ?? 'unknown';
  }

  /// Missing plugin (desktop/web/tests) returns null.
  /// Native [PlatformException] becomes [StateError] so callers do not depend
  /// on the Flutter services layer.
  Future<T?> _invoke<T>(String method, [Object? arguments]) async {
    try {
      return await _channel.invokeMethod<T>(method, arguments);
    } on MissingPluginException {
      return null;
    } on PlatformException catch (error) {
      throw StateError(
        error.message ?? '${error.code}: $method failed',
      );
    }
  }
}
