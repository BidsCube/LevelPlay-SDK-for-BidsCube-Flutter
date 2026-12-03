Pod::Spec.new do |s|
  s.name             = 'bidscube_levelplay_flutter'
  s.version          = '1.2.13'
  s.summary          = 'Lightweight Bidscube LevelPlay wiring for Flutter'
  s.description      = 'Depends on LevelPlayMediationBidscubeAdapter; load/show via unity_levelplay_mediation.'
  s.homepage         = 'https://github.com/BidsCube/LevelPlay-SDK-Flutter'
  s.license          = { :type => 'MIT' }
  s.author           = { 'Bidscube' => 'dev@bidscube.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'Classes/**/*.{swift,h,m}'
  s.resource_bundles = {
    'bidscube_levelplay_flutter_Privacy' => ['Classes/PrivacyInfo.xcprivacy']
  }
  s.dependency 'Flutter'
  s.dependency 'LevelPlayMediationBidscubeAdapter', '1.1.0'
  s.dependency 'IronSourceSDK', '9.3.0.0'
  s.platform = :ios, '14.0'
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
  s.swift_version = '5.0'
end
