//
//  Dish.swift
//  Little Lemon Capstone
//
//  Created by Andrew Tomenko on 30.12.2025.
//

import Foundation
import SwiftUI
import SwiftData

struct DishDTO: Codable {
    let title: String
    let description: String
    let price: Double
    let category: String
    let image: String?
}

@Model
final class DishDB {
    var title: String
    var desc: String
    var price: Double
    
    init(
        title: String,
        dishDescription: String,
        price: Double
    ) {
        self.title = title
        self.desc = dishDescription
        self.price = price
    }
}

struct Dish: Hashable {
    enum Category: String, CaseIterable {
        case starter = "Starters"
        case main = "Mains"
        case dessert = "Desserts"
        case drink = "Drinks"
    }
    
    let id = UUID()
    
    let title: String
    let description: String
    let price: Double
    let category: Category
    let image: String?
}

extension Dish {
    static func previewMock() -> Dish {
        Dish(title: "Greek Salad",
             description: "Fresh tomatoes, cucumbers, red onions, green peppers and Kalamata olives, tossed with extra virgin olive oil and topped with creamy feta cheese.",
             price: 11.99,
             category: .starter,
             image: nil
        )
    }
}
