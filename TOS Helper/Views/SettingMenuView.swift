//
//  SettingMenuView.swift
//  TOS Helper
//
//  Created by sora on 2025/10/27.
//

import SwiftUI

struct SettingMenuView: View {
  var onClick: () -> Void

  var body: some View {
    Button { onClick() } label: {
      Image(systemName: "gearshape")
    }
  }
}

#Preview {
  SettingMenuView(onClick: {})
}
