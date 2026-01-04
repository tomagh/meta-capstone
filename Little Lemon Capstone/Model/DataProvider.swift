//
//  DishDataProvider.swift
//  Little Lemon Capstone
//
//  Created by Andrew Tomenko on 31.12.2025.
//

import Foundation

class DataProvider {
    static func fetchMockFoodData() async throws -> Data {
        let urlString = Bundle.main.path(forResource: "food-mock", ofType: "json")
        guard let urlString else {
            throw AppError.fetchDataError
        }
        return try Data(contentsOf: URL(filePath: urlString))
    }
    
    static func fetchDishes() async throws -> [Dish] {
        let data = try await fetchMockFoodData()
        let receivedDishes = try JSONDecoder().decode([DishDTO].self, from: data)
        return try receivedDishes.map { dishDTO in
            guard let category = Dish.Category(rawValue: dishDTO.category) else {
                throw AppError.invalidDTOObject
            }
            
            return Dish(title: dishDTO.title,
                        description: dishDTO.description,
                        price: dishDTO.price,
                        category: category,
                        image: dishDTO.image)
        }
    }
    
    static func urlForImage(_ image: String) -> URL? {
        guard let path = Bundle.main.path(forResource: image, ofType: "jpg") else {
            return nil
        }
        return URL(filePath: path)
    }
    
    static var firstName: String? {
        get {
            UserDefaults .standard.string(forKey: "FirstName")
        }
        set {
            UserDefaults.standard.setValue(newValue, forKey: "FirstName")
        }
    }
    
    static var lastName: String? {
        get {
            UserDefaults .standard.string(forKey: "LastName")
        }
        set {
            UserDefaults.standard.setValue(newValue, forKey: "LastName")
        }
    }
    
    static var email: String? {
        get {
            UserDefaults .standard.string(forKey: "AccountEmail")
        }
        set {
            UserDefaults.standard.setValue(newValue, forKey: "AccountEmail")
        }
    }
}

extension DataProvider {
    static func previewMock() -> HomeViewModel {
        return HomeViewModel(dishes: [
            Dish.previewMock(),
            Dish.previewMock(),
            Dish.previewMock(),
            Dish.previewMock(),
            Dish.previewMock(),
            Dish.previewMock(),
            Dish.previewMock(),
            Dish.previewMock(),
            Dish.previewMock(),
            Dish.previewMock(),
            Dish.previewMock(),
            Dish.previewMock(),
        ])
    }
}

