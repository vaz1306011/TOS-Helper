//
//  TOS_HelperApp.swift
//  TOS Helper
//
//  Created by sora on 2025/9/17.
//

import SwiftUI
import UserNotifications

@main
struct TOS_HelperApp: App {
  init() {
    UNUserNotificationCenter.current().delegate = NotificationDelegate.shared
  }

  var body: some Scene {
    WindowGroup {
      ContentView()
    }
  }
}
