//
//  AddTabView.swift
//  TOS Helper
//
//  Created by sora on 2025/10/6.
//

import SwiftUI
import RswiftResources

struct AddTabView: View {
  var onSave: (GameData) -> Void
  var onCancel: () -> Void
  var onComplete: (() -> Void)?

  @State private var gameData: GameData = .init("", recoveryInterval: 8)

  var body: some View {
    NavigationStack {
      Form {
        Section(header: Text(R.string.localizable.game_name())) {
          TextField(R.string.localizable.game_name(), text: $gameData.name)
        }
        Section(header: Text(R.string.localizable.recovery_interval())) {
          TextField(
            R.string.localizable.recovery_interval(),
            value: $gameData.staminaManager.recoveryInterval,
            format: .number
          )
        }
      }
      .navigationTitle(R.string.localizable.add_timer())
      .toolbar {
        ToolbarItem(placement: .confirmationAction) {
          Button {
            onSave(gameData)
            onComplete?()
          } label: {
            Image(systemName: "checkmark")
          }
          .disabled(!gameData.isNameValid || !gameData.isRecoveryIntervalValid)
        }
        ToolbarItem(placement: .cancellationAction) {
          Button {
            onCancel()
            onComplete?()
          } label: { Image(systemName: "xmark") }
        }
      }
    }
  }
}

// MARK: - Preview
#Preview {
  AddTabView(onSave: { _ in }, onCancel: {})
}
