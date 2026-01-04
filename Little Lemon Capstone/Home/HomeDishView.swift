//
//  HomeDishView.swift
//  Little Lemon Capstone
//
//  Created by Andrew Tomenko on 30.12.2025.
//

import SwiftUI

struct HomeDishView: View {
    let dish: Dish
    
    var image: Image {
        var result: Image? = nil
        if let image = dish.image {
            result = Image(image, bundle: Bundle.main)
        }
        return result ?? Image("Mediterranean")
    }
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 8) {
                Text(dish.title)
                    .font(.system(size: 20, weight: .semibold, design: .serif))
                Text(dish.description)
                    .foregroundStyle(Color("ColorBrandGreen"))
                    .font(.system(size: 16, design: .serif))
                    .lineLimit(2)
                    .truncationMode(.tail)
                Text(dish.userPrice)
                    .foregroundStyle(Color("ColorBrandGreen"))
                    .font(.system(size: 18, weight: .bold, design: .serif))
            }
            
            image
                .resizable()
                .scaledToFill()
                .frame(maxWidth: 90, maxHeight: 90)
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}

#Preview {
    HomeDishView(dish: Dish.previewMock())
        .padding()
}
