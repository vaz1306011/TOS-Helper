//
//  TimerTabView.swift
//  TOS Timer
//
//  Created by sora on 2025/9/17.
//

import Combine
import RswiftResources
import SwiftUI

struct TimerTabView: View {
  // MARK: - Properties
  @Binding var gameData: GameData

  @State private var timerCancellable: AnyCancellable?
  private let timer = Timer.publish(every: 1, on: .main, in: .common)
    .autoconnect()

  @FocusState private var isFocused: Bool

  // MARK: - Init
  init(_ gameData: Binding<GameData>) {
    self._gameData = gameData
  }

  // MARK: - Body
  var body: some View {
    GeometryReader { geometry in
      VStack {
        staminaInput
          .frame(width: geometry.size.width * 0.8)

        TimePickerView(
          maxMinute: $gameData.staminaManager.recoveryInterval,
          minute: $gameData.staminaManager.nextRecovery.minute,
          second: $gameData.staminaManager.nextRecovery.second,
          isLocked: $gameData.isCounting
        )
        .frame(width: geometry.size.width * 0.5)

        counterButton
      }
      .frame(maxWidth: .infinity, alignment: .center)
    }
    .onAppear {
      handleTimer()
      refreshStaminaNotifications()
    }
    .onChange(of: gameData.isCounting) { _, _ in
      gameData.staminaManager.setFullStaminaTime()
      gameData.staminaManager.setTargetStaminaTime()
      refreshStaminaNotifications()
    }
    .onChange(of: gameData.staminaManager.currentStamina) { _, _ in
      gameData.staminaManager.setFullStaminaTime()
      gameData.staminaManager.setTargetStaminaTime()
      if !gameData.isCounting {
        refreshStaminaNotifications()
      }
    }
    .onChange(of: gameData.staminaManager.maxStamina) { _, _ in
      gameData.staminaManager.setFullStaminaTime()
      refreshStaminaNotifications()
    }
    .onChange(of: gameData.staminaManager.targetStamina) { _, _ in
      gameData.staminaManager.setTargetStaminaTime()
      refreshStaminaNotifications()
    }
    .onChange(of: gameData.staminaManager.recoveryInterval) { _, _ in
      gameData.staminaManager.setFullStaminaTime()
      gameData.staminaManager.setTargetStaminaTime()
      refreshStaminaNotifications()
    }
  }
}

// MARK: - Subviews
private extension TimerTabView {
  @ViewBuilder
  var staminaInput: some View {
    HStack {
      TextBarView(
        R.string.localizable.current_stamina(),
        $gameData.staminaManager.currentStamina
      )
      .focused($isFocused)
      TextBarView(
        R.string.localizable.max_stamina(),
        $gameData.staminaManager.maxStamina,
        subText: $gameData.staminaManager.fullStaminaTime
      )
      .focused($isFocused)
      TextBarView(
        R.string.localizable.target_stamina(),
        $gameData.staminaManager.targetStamina,
        subText: $gameData.staminaManager.targetStaminaTime
      )
      .focused($isFocused)
    }
    .toolbar {
      ToolbarItemGroup(placement: .keyboard) {
        Spacer()
        Button(action: { isFocused = false },
               label: { Image(systemName: "xmark") })
      }
    }
  }

  @ViewBuilder
  var counterButton: some View {
    Button(action: {
      gameData.isCounting.toggle()
      handleTimer()
    }) {
      Text(gameData.isCounting ?
        R.string.localizable.stop() : R.string.localizable.start()
      )
        .padding(.horizontal, 30)
        .padding(.vertical)
        .background(Color.gray.opacity(0.2))
        .cornerRadius(50)
    }
    .padding(.top, 70)
  }
}

// MARK: - Timer logic
private extension TimerTabView {
  func handleTimer() {
    if gameData.isCounting {
      timerCancellable = timer.sink { _ in gameData.staminaManager.tick() }
    } else {
      timerCancellable?.cancel()
      timerCancellable = nil
    }
  }

  func refreshStaminaNotifications() {
    let notificationManager = NotificationManager.shared
    let fullId = "full_stamina_\(gameData.id.uuidString)"
    let targetId = "target_stamina_\(gameData.id.uuidString)"

    notificationManager.cancelNotification(identifier: fullId)
    notificationManager.cancelNotification(identifier: targetId)

    guard gameData.isCounting else { return }

    let now = Date()
    let currentStamina = gameData.staminaManager.currentStamina
    let maxStamina = gameData.staminaManager.maxStamina
    let targetStamina = gameData.staminaManager.targetStamina

    if currentStamina < maxStamina,
       let fullTime = gameData.staminaManager.fullStaminaTime,
       fullTime > now {
      notificationManager.scheduleNotification(
        at: fullTime,
        title: R.string.localizable.full_stamina_notification_title(),
        body: R.string.localizable.full_stamina_notification_body(gameData.name),
        identifier: fullId
      )
    }

    if targetStamina > currentStamina,
       targetStamina < maxStamina,
       let targetTime = gameData.staminaManager.targetStaminaTime,
       targetTime > now {
      notificationManager.scheduleNotification(
        at: targetTime,
        title: R.string.localizable.target_stamina_notification_title(),
        body: R.string.localizable.target_stamina_notification_body(gameData.name),
        identifier: targetId
      )
    }
  }
}

// MARK: - Preview
#Preview {
  TimerTabView(.constant(GameData("", recoveryInterval: 8)))
}
