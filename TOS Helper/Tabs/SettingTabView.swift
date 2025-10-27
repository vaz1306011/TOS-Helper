//
//  SettingTabView.swift
//  TOS Helper
//
//  Created by sora on 2025/10/24.
//

import RswiftResources
import SwiftUI

struct SettingTabView: View {
  var body: some View {
    NavigationStack {
      Form {
        Section(header: Text("操作")) {
          Button(R.string.localizable.request_notification_permission()) {
            NotificationManager.shared.requestPermission()
          }
        }
      }
      .navigationTitle(R.string.localizable.settings())
    }
  }
}

#Preview {
  SettingTabView()
}
