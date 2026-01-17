platform :ios, '11.0'
use_frameworks!

target 'MyShop' do
  pod 'Firebase/Core'
  pod 'Firebase/Database'
end

# Post-install hooks
post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '13.0'
    end
  end
end