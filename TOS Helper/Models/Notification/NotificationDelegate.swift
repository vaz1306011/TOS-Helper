//
//  NotificationDelegate.swift
//  TOS Helper
//
//  Created by sora on 2025/10/20.
//

import UserNotifications

final class NotificationDelegate: NSObject, UNUserNotificationCenterDelegate {
  static let shared = NotificationDelegate()

  private func extractGameId(from identifier: String) -> UUID? {
    guard let idString = identifier.split(separator: "_").last else { return nil }
    return UUID(uuidString: String(idString))
  }

  private func openExternalAppIfPossible(from identifier: String) {
    guard let id = extractGameId(from: identifier) else { return }
    let gameDataList = DataStore.share.load()
    guard let gameData = gameDataList.first(where: { $0.id == id }) else { return }
    let link = gameData.scheme.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !link.isEmpty else { return }

    Task { @MainActor in
      _ = await ExternalAppManager.shared.openApp(scheme: link)
    }
  }
  
  // App 在前景時收到通知
  func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    willPresent notification: UNNotification,
    withCompletionHandler completionHandler:
    @escaping (UNNotificationPresentationOptions) -> Void
  ) {
    completionHandler([]) // 前景不顯示通知
  }
  
  // 使用者點擊通知時
  func userNotificationCenter(
    _ center: UNUserNotificationCenter,
    didReceive response: UNNotificationResponse,
    withCompletionHandler completionHandler: @escaping () -> Void
  ) {
    let id = response.notification.request.identifier
    
    if id.hasPrefix("full_stamina_") || id.hasPrefix("target_stamina_") {
      openExternalAppIfPossible(from: id)
    }
    
    completionHandler()
  }
}
