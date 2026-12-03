# LevelPlay instantiates these classes by reflection. Keep the entry points only.
-keep class com.ironsource.adapters.custom.bidscube.BidscubeCustomAdapter { *; }
-keep class com.ironsource.adapters.custom.bidscube.BidscubeCustomBanner { *; }
-keep class com.ironsource.adapters.custom.bidscube.BidscubeCustomInterstitial { *; }
-keep class com.ironsource.adapters.custom.bidscube.BidscubeCustomRewardedVideo { *; }

# Flutter plugin registrant looks up this class by name.
-keep class com.bidscube.levelplay.flutter.BidscubeLevelPlayFlutterPlugin { *; }
