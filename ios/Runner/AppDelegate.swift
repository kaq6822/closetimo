import Flutter
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // 006 — 앱이 켜져 있을 때도 알림을 보이고, 누른 알림을 플러그인이 받게 한다.
    UNUserNotificationCenter.current().delegate = self as UNUserNotificationCenterDelegate
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    // 005 — 기기 내 사진 분석 채널(배경 제거·분류·기기 내 AI).
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "ClosetimoVisionChannel") {
      ClosetimoVisionChannel.register(with: registrar.messenger())
    }
  }
}
