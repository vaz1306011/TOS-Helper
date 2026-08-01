//
//  EditTabView+Logic.swift
//  TOS Helper
//
//  Created by sora on 2025/10/23.
//

import Foundation

// MARK: - Quit Logic
extension EditTabView {
  func tryQuit() {
    guard gameData != tempGameData else {
      onCancel()
      onComplete?()
      return
    }
    showCancelAlert = true
  }
}
