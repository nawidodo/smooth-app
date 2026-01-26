import UIKit
import Flutter

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    
    // Start NSLog loop on background thread for testing Log Hiding (Test Case 8)
    startNSLogLoop()
    
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
  
  // NSLog loop for testing AppSuit Log Hiding feature
  private func startNSLogLoop() {
    DispatchQueue.global(qos: .background).async {
      var counter = 0
      while true {
        counter += 1
        NSLog("🔍 [AppSuit Test] Log message #%d - Testing Log Hiding feature", counter)
        NSLog("📱 [AppSuit Test] App is running - Counter: %d", counter)
        NSLog("⚙️ [AppSuit Test] Background logging active - Iteration: %d", counter)
        
        // Sleep for 2 seconds to avoid flooding logs
        Thread.sleep(forTimeInterval: 2.0)
      }
    }
  }
}
