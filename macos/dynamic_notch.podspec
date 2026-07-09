#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint dynamic_notch.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'dynamic_notch'
  s.version          = '0.0.1'
  s.summary          = 'A macOS Dynamic Island / notch overlay window for Flutter.'
  s.description      = <<-DESC
Raise a Flutter window above the menu bar to draw over the MacBook notch, read
notch geometry, and bring your own content.
                       DESC
  s.homepage         = 'https://github.com/0xharkirat/dynamic_notch'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Harkirat Singh' => '65155920+0xharkirat@users.noreply.github.com' }

  s.source           = { :path => '.' }
  s.source_files = 'dynamic_notch/Sources/dynamic_notch/**/*.swift'
  s.resource_bundles = {'dynamic_notch_privacy' => ['dynamic_notch/Sources/dynamic_notch/PrivacyInfo.xcprivacy']}
  s.dependency 'FlutterMacOS'

  s.platform = :osx, '10.11'
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
  s.swift_version = '5.0'
end
