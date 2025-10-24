//
//  EditTabView+Logic.swift
//  TOS Helper
//
//  Created by sora on 2025/10/23.
//

import Foundation

// MARK: - Check Logic
extension EditTabView {
  func isNameValid() -> Bool {
    !tempGameData.name.isEmpty
  }

  func isRecoveryIntervalValid() -> Bool {
    let recoveryInterval = tempGameData.staminaManager.recoveryInterval
    return recoveryInterval > 0 && recoveryInterval.isMultiple(of: 1)
  }
}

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
