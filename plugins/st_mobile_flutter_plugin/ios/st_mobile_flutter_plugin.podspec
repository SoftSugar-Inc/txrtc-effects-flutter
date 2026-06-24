#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint s_t_mobile_flutter_plugin.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'st_mobile_flutter_plugin'
  s.version          = '0.0.1'
  s.summary          = 'A new Flutter project.'
  s.description      = <<-DESC
A new Flutter project.
                       DESC
  s.homepage         = 'http://example.com'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Your Company' => 'email@example.com' }
  s.source           = { :path => '.' }
  s.source_files = 'Classes/**/*'
#  s.public_header_files = 'Classes/**/**/*.h'
  s.dependency 'Flutter'
  s.dependency 'TXCustomBeautyProcesserPlugin','1.0.2'
  s.platform = :ios, '9.0'
  
  s.vendored_libraries = 'Classes/st_mobile_sdk/libs/ios_os-universal/libst_mobile.a'
  s.xcconfig = {
    'OTHER_LDFLAGS' => '-lc++ -lz'
  }
  s.resource_bundles = {
    'st_mobile_flutter_plugin' => ['Assets/*.lic']
  }
  
  
  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
end
