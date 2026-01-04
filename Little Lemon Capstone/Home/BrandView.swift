//
//  BrandView.swift
//  Little Lemon Capstone
//
//  Created by Andrew Tomenko on 29.12.2025.
//

import SwiftUI

struct BrandView: View {
    var body: some View {
        VStack(alignment: .leading) {
            Text("Little Lemon")
                .foregroundStyle(Color("ColorBrandYellow"))
                .font(.system(size: 40, weight: .semibold, design: .serif))
            Text("Chicago")
                .foregroundStyle(Color(.white))
                .font(.system(size: 24, weight: .semibold, design: .serif))
            HStack(alignment: .top) {
                Text("We are a family owned Mediterranean restaurant, focused on traditional recipes served with a modern twist.")
                    .foregroundStyle(Color(.white))
                    .font(.system(size: 14, design: .serif))
                    .padding(.trailing)

                Image("Mediterranean")
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: 120, maxHeight: 120)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color("ColorBrandGreen"))
    }
}

#Preview {
    BrandView()
}
