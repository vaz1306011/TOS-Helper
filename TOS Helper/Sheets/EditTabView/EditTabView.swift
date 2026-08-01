//
//  EditTabView.swift
//  TOS Helper
//
//  Created by sora on 2025/10/6.
//

import RswiftResources
import SwiftUI

struct EditTabView: View {
  private struct ExternalAppOption: Identifiable {
    let id: String
    let title: String
    let link: String?
  }

  private static let customAppId = "custom"
  private static let appOptionLinks: [(id: String, link: String)] = [
    ("tos", "toszh://"),
  ]

  // MARK: - Properties
  @Binding var gameData: GameData
  var onSave: () -> Void
  var onCancel: () -> Void
  var onComplete: (() -> Void)?

  @State var tempGameData: GameData

  @State var showCancelAlert: Bool = false
  @State private var currentDetent = PresentationDetent.large
  @State private var selectedAppId: String
  @State private var customAppLink: String

  // MARK: - Init
  init(
    gameData: Binding<GameData>,
    onSave: @escaping () -> Void,
    onCancel: @escaping () -> Void,
    onComplete: @escaping () -> Void = {}
  ) {
    self._gameData = gameData
    self.onSave = onSave
    self.onCancel = onCancel
    self.onComplete = onComplete
    // Proper @State initialization inside init
    self._tempGameData = State(initialValue: gameData.wrappedValue)
    let initialLink = gameData.wrappedValue.scheme
    if let matchedId = Self.appOptionLinks.first(where: { $0.link == initialLink })?.id {
      self._selectedAppId = State(initialValue: matchedId)
    } else {
      self._selectedAppId = State(initialValue: Self.customAppId)
    }
    self._customAppLink = State(initialValue: initialLink)
  }

  private var appOptions: [ExternalAppOption] {
    var options = [
      ExternalAppOption(
        id: Self.customAppId,
        title: R.string.localizable.external_app_custom(),
        link: nil
      ),
    ]
    options.append(contentsOf: Self.appOptionLinks.map { option in
      ExternalAppOption(
        id: option.id,
        title: titleForAppId(option.id),
        link: option.link
      )
    })
    return options
  }

  private func titleForAppId(_ id: String) -> String {
    switch id {
    case "tos": return R.string.localizable.external_app_option_tos()
    default: return id
    }
  }

  // MARK: - Body
  var body: some View {
    NavigationStack {
      Form {
        Section(header: Text(R.string.localizable.game_name())) {
          TextField(R.string.localizable.game_name(), text: $tempGameData.name)
        }
        Section(header: Text(R.string.localizable.recovery_interval())) {
          TextField(
            R.string.localizable.recovery_interval(),
            value: $tempGameData.staminaManager.recoveryInterval,
            format: .number
          )
        }
        Section(header: Text(R.string.localizable.external_app())) {
          Picker(R.string.localizable.external_app_picker(), selection: $selectedAppId) {
            ForEach(appOptions) { option in
              Text(option.title).tag(option.id)
            }
          }
          .onChange(of: selectedAppId) { _, newValue in
            if let option = appOptions.first(where: { $0.id == newValue }),
               let link = option.link
            {
              tempGameData.scheme = link
            } else {
              tempGameData.scheme = customAppLink
            }
          }

          if selectedAppId == Self.customAppId {
            TextField(
              R.string.localizable.external_app_custom_placeholder(),
              text: $customAppLink
            )
            .textInputAutocapitalization(.never)
            .keyboardType(.URL)
            .onChange(of: customAppLink) { _, newValue in
              if selectedAppId == Self.customAppId {
                tempGameData.scheme = newValue
              }
            }
          }
        }
      }
      .navigationTitle(R.string.localizable.edit_timer())
      .toolbar {
        ToolbarItem(placement: .confirmationAction) {
          Button {
            gameData.name = tempGameData.name
            gameData.staminaManager.recoveryInterval = tempGameData.staminaManager.recoveryInterval
            gameData.scheme = tempGameData.scheme
            gameData.staminaManager.nextRecovery.minute = min(
              gameData.staminaManager.nextRecovery.minute,
              tempGameData.staminaManager.nextRecovery.MAX_MINUTE
            )
            onSave()
            onComplete?()
          } label: { Image(systemName: "checkmark") }
            .disabled(!tempGameData.isNameValid || !tempGameData.isRecoveryIntervalValid)
        }
        ToolbarItem(placement: .cancellationAction) {
          Button(action: { tryQuit() }) {
            Image(systemName: "xmark")
          }
          .confirmationDialog(
            R.string.localizable.confirm_remove_changes(),
            isPresented: $showCancelAlert,
            titleVisibility: .visible
          ) {
            Button(
              R.string.localizable.discard_all_changes(),
              role: .destructive
            ) {
              onCancel()
              onComplete?()
            }
          }
        }
      }
    }
    .interactiveDismissDisabled()
    .presentationDetents([.large, .fraction(0.9)], selection: $currentDetent)
    .onChange(of: currentDetent) { _, newValue in
      if newValue == .fraction(0.9) {
        tryQuit()
        currentDetent = .large
      }
    }
  }
}

// MARK: - Preview
#Preview {
  EditTabView(
    gameData: .constant(GameData("", recoveryInterval: 8)),
    onSave: {},
    onCancel: {}
  )
}
