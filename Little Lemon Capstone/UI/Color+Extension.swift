//
//  Color+Extension.swift
//  Little Lemon Capstone
//
//  Created by Andrew Tomenko on 30.12.2025.
//

import SwiftUI

extension Color {
    init(gray: Double) {
        self.init(red: gray, green: gray, blue: gray)
    }
    
    static var brandGreen: Color {
        return Color("ColorBrandGreen")
    }
}
