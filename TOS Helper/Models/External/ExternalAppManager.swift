//
//  ExternalAppManager.swift
//  TOS Helper
//
//  Created by sora on 2025/10/20.
//

import UIKit

final class ExternalAppManager {
  static let shared = ExternalAppManager()

  @MainActor
  func openApp(scheme: String) async -> Bool {
    guard let url = URL(string: scheme) else { return false }
    return await UIApplication.shared.open(url)
  }
}
