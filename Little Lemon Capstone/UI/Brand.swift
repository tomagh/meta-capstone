//
//  CheckBoxRow.swift
//  Little Lemon Capstone
//
//  Created by Andrew Tomenko on 04.01.2026.
//

import SwiftUI

struct BrandCheckbox: View {
    @Binding var isChecked: Bool
    let title: String
    

    var body: some View {
        Button {
            isChecked.toggle()
        } label: {
            HStack(spacing: 8) {
                Image(systemName: isChecked ? "checkmark.square.fill" : "square")
                    .foregroundStyle(isChecked ? Color.brandGreen : .secondary)
                Text(title)
                    .foregroundStyle(Color.brandGreen)
            }
        }
        .buttonStyle(.plain)
    }
}

struct BrandText: View {
    let title: String
    init(_ title: String) {
        self.title = title
    }
    
    var body: some View {
        Text(title)
            .foregroundStyle(Color.brandGreen)
    }
}
