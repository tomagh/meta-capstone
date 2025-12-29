//
//  Item.swift
//  Little Lemon Capstone
//
//  Created by Andrew Tomenko on 29.12.2025.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
