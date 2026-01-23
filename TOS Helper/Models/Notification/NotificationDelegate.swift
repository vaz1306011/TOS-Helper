//
//  NotificationDelegate.swift
//  TOS Helper
//
//  Created by sora on 2025/10/20.
//

import UserNotifications

final class NotificationDelegate: NSObject, UNUserNotificationCenterDelegate {
  static let shared = NotificationDelegate()
  
  // App 在前景時收到通知
  func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    willPresent notification: UNNotification,
    withCompletionHandler completionHandler:
    @escaping (UNNotificationPresentationOptions) -> Void
  ) {
    completionHandler([.banner, .sound]) // 顯示通知
  }
  
  // 使用者點擊通知時
  func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    didReceive response: UNNotificationResponse,
    withCompletionHandler completionHandler: @escaping () -> Void
  ) {
    let id = response.notification.request.identifier
    
    if id.hasPrefix("full_stamina_") {
      // 👉 執行你要的函式
//      StaminaManager.shared.handleFullStaminaNotification()
    }

    if id.hasPrefix("target_stamina_") {
      // 👉 執行你要的函式
//      StaminaManager.shared.handleTargetStaminaNotification()
    }
    
    completionHandler()
  }
}
