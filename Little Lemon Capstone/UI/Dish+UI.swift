//
//  Dish+UI.swift
//  Little Lemon Capstone
//
//  Created by Andrew Tomenko on 30.12.2025.
//

extension Dish {
    var userPrice: String {
        String(format: "$%.2f", price)
    }
}
