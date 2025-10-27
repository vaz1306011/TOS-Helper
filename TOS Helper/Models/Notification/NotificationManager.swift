//
//  NotificationManager.swift
//  TOS Helper
//
//  Created by sora on 2025/10/20.
//

import UserNotifications

class NotificationManager {
  static let shared = NotificationManager()
  private init() {}
  
  func requestPermission() {
    UNUserNotificationCenter.current().requestAuthorization(
      options: [.alert, .sound, .badge]
    ) { granted, error in
      // 處理授權結果
    }
  }
  
  func scheduleNotification(at date: Date, title: String, body: String, identifier: String) {
    let content = UNMutableNotificationContent()
    content.title = title
    content.body = body
    content.sound = .default
    
    let comps = Calendar.current.dateComponents(
      [.year, .month, .day, .hour, .minute, .second],
      from: date
    )
    let trigger = UNCalendarNotificationTrigger(dateMatching: comps, repeats: false)
    
    let request = UNNotificationRequest(
      identifier: identifier,
      content: content,
      trigger: trigger
    )
    
    UNUserNotificationCenter.current().add(request) { error in
      if let e = error {
        print("通知排程錯誤：", e)
      }
    }
  }
  
  func cancelNotification(identifier: String) {
    UNUserNotificationCenter.current().removePendingNotificationRequests(
      withIdentifiers: [identifier]
    )
  }
}
