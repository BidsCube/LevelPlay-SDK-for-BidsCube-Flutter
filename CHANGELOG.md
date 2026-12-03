# Changelog

## [1.2.13] - 2026-12-03

### Fixed

- Android library `version` now matches `pubspec.yaml` (was `2.0.0`).
- Android depends on published `com.bidscube:levelplay-bidscube-adapter:1.2.13` and `compileOnly` `mediation-sdk:9.2.0`. No vendored adapter sources or AARs.
- iOS pod depends on `LevelPlayMediationBidscubeAdapter` `1.1.0` and `IronSourceSDK` `9.3.0.0`. Deployment target is iOS 14.0, matching the adapter.
- Consumer ProGuard keeps only the LevelPlay custom-adapter entry points and this plugin class.
- `PrivacyInfo.xcprivacy` is bundled with the iOS plugin.
- `MethodChannel` calls catch `MissingPluginException` and `PlatformException`.

### Added

- README compatibility matrix: Flutter plugin, LevelPlay Flutter SDK, Android/iOS adapters, and core SDK.
- MethodChannel unit tests.

## 1.0.4

### Added

- Expanded `BidscubeLevelPlayConfig` (timeout, test mode, privacy, OpenRTB pod flags) aligned with base `bidscube_sdk_flutter` init surface
- `BidscubeLevelPlayFlutter.getUserId`, `isInitialized`, `cleanup`
- Android pre-init applies privacy + pod flags when provided
- Android TV support: `LevelPlayVideoFullscreenPolicy` + `setVideoFullscreenPolicy` / `getVideoFullscreenPolicy` (native `FullscreenPolicy.AUTO` on Leanback)
- Android adapter dependency floor bumped to `1.1.0` (SDK full-video `1.2.12`)

### Fixed

- Android Flutter pre-init now sets `videoAdsEnabled(true)` so LevelPlay video/rewarded is not disabled when this package initializes first

## 1.0.3

### Added

- `BidscubeLevelPlayFlutter.setUserId` — runtime update of publisher user id after initialize (SSP `user_id` for postback)

## 2.0.2

### Changed

- Native Android/iOS adapter dependency floor bumped to `1.0.2` (includes `setUserId` / `user_id` postback support)

## 2.0.1

### Added

- `BidscubeLevelPlayConfig.userId` — forwarded to native `SDKConfig.userId` and sent as SSP query param `user_id` (for postback)

### Changed

- Native Android/iOS adapter dependency floor bumped to `1.0.1`

## 2.0.0

**Breaking:** Replaced the heavy direct SDK plugin (`bidscube_sdk_flutter`) with a lightweight LevelPlay wiring package (`bidscube_levelplay_flutter`).

### Added

- Minimal Dart API: `BidscubeLevelPlayFlutter.initialize`, `getNativeSdkVersion`, `getAdapterVersion`
- Android dependency on `com.bidscube:levelplay-bidscube-adapter`
- iOS dependency on `LevelPlayMediationBidscubeAdapter`
- `scripts/validate-package.sh`

### Removed

- Direct ad widgets, PlatformViews, VAST/OpenRTB Dart parsers, HTTP ad client, example app, and multi-platform desktop/web targets

### Notes

- Load/show must use Unity's official `unity_levelplay_mediation` plugin
- OpenRTB 2.6 response parsing is not implemented yet in native SDKs

## 1.0.0

Legacy full direct SDK package (`bidscube_sdk_flutter`). Superseded by 2.0.0 for LevelPlay mediation use cases.
