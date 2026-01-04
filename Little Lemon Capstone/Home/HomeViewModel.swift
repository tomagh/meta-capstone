//
//  HomeViewModel.swift
//  Little Lemon Capstone
//
//  Created by Andrew Tomenko on 29.12.2025.
//

import Foundation

class HomeViewModel {
    var dishes: [Dish]
    
    init(dishes: [Dish] = []) {
        self.dishes = dishes
    }
}

