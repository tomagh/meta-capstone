//
//  HomeView.swift
//  Little Lemon Capstone
//
//  Created by Andrew Tomenko on 29.12.2025.
//

import SwiftUI
import SwiftData

enum Route: Hashable {
    case home
    case profile
}

struct HomeView: View {
    @Environment(\.modelContext) private var modelContext

    @State var showProfile = false
    
    @State var searchText: String = ""
    @State var dishes: [Dish] = []
    @Query var dishesDTO: [DishDB] = []
    @State var dishesFetchError: Error? = nil

    // MARK: - Filters
    @State var startersSelected: Bool = false
    @State var mainsSelected: Bool = false
    @State var dessertsSelected: Bool = false
    @State var drinksSelected: Bool = false

    var filters: Set<Dish.Category> {
        var result = Set<Dish.Category>()
        if startersSelected { result.insert(.starter) }
        if mainsSelected { result.insert(.main) }
        if dessertsSelected { result.insert(.dessert) }
        if drinksSelected { result.insert(.drink) }
        return result
    }

    var filtersView: some View {
        HStack {
            Toggle("Starters", isOn: $startersSelected)
                .foregroundStyle(Color("ColorBrandGreen"))
                .toggleStyle(.button)
                .buttonStyle(.bordered)
            Spacer()
            Toggle("Mains", isOn: $mainsSelected)
                .foregroundStyle(Color("ColorBrandGreen"))
                .toggleStyle(.button)
                .buttonStyle(.bordered)
            Spacer()
            Toggle("Desserts", isOn: $dessertsSelected)
                .foregroundStyle(Color("ColorBrandGreen"))
                .toggleStyle(.button)
                .buttonStyle(.bordered)
            Spacer()
            Toggle("Drinks", isOn: $drinksSelected)
                .foregroundStyle(Color("ColorBrandGreen"))
                .toggleStyle(.button)
                .buttonStyle(.bordered)
        }
    }
    
    // MARK: - Body
    
    var fixedHeader: some View {
        VStack(alignment: .leading) {
            Text("ORDER FOR DELIVERY!")
                .font(.system(size: 16, weight: .heavy))
            
            self.filtersView
        }
        .padding()
    }
    
    func searchPredicate(searchText: String) -> Predicate<Dish> {
        let filters = Array(self.filters.map{ $0.rawValue }) // convert to array
        return #Predicate<Dish> { dish in
            (searchText.isEmpty || dish.title.localizedStandardContains(searchText)) &&
            (filters.isEmpty || filters.contains(dish.category.rawValue))
        }
    }
    
    var filteredDishes: [Dish] {
        let result = try? self.dishes.filter(self.searchPredicate(searchText: searchText))
        return result ?? []
    }
    
    var body: some View {
        NavigationStack {
            if showProfile {
                ProfileView {
                    showProfile = false
                }
            } else {
                ScrollView {
                    LazyVStack(alignment: .leading, pinnedViews: [.sectionHeaders]) {
                        BrandView()
                        
                        Section {
                            ForEach(filteredDishes, id: \.self) { dish in
                                HomeDishView(dish: dish)
                                    .padding()
                                    .onTapGesture {
                                        print("Dish added: \(dish)")
                                    }
                            }
                        } header: {
                            self.fixedHeader
                                .background(Color(.systemBackground))
                        }
                    }
                }
                .withLogoNavigation(profileButtonAction: {
                    showProfile = true
                })
                .searchable(text: $searchText)
                .listStyle(.plain)
            }
        }
        .task {
            do {
                let dishesDTO = try await DataProvider.fetchDishes().map {
                    DishDB(title: $0.title,
                           dishDescription: $0.description,
                           price: $0.price)
                }
                for dish in dishesDTO {
                    modelContext.insert(dish)
                }
                self.dishes = try await DataProvider.fetchDishes()
                print(self.dishes)
            } catch {
                self.dishesFetchError = error
            }
        }
        .alert(
            "Error",
            isPresented: Binding(
                get: { dishesFetchError != nil },
                set: { _ in dishesFetchError = nil }
            )
        ) {
            Button("OK", role: .cancel) {
                // TODO
            }
        } message: {
            Text(dishesFetchError?.localizedDescription ?? "Unknown error")
        }
    }
}

#Preview {
    HomeView()
}
