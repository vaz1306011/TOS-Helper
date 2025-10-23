//
//  ToolBarView.swift
//  TOS Helper
//
//  Created by sora on 2025/10/20.
//

import RswiftResources
import SwiftUI

struct ToolbarMenuView: View {
  var onAdd: () -> Void
  var onEdit: () -> Void
  var onDelete: () -> Void

  var body: some View {
    Menu {
      Button(R.string.localizable.add()) { onAdd() }
      Button(R.string.localizable.edit()) { onEdit() }
      Button(R.string.localizable.delete()) { onDelete() }
    } label: {
      Image(systemName: "ellipsis.circle.fill")
        .font(.title)
    }
  }
}

#Preview {
  ToolbarMenuView(onAdd: {}, onEdit: {}, onDelete: {})
}
