//
//  ContentView.swift
//  Little Lemon Capstone
//
//  Created by Andrew Tomenko on 29.12.2025.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext

    @State private var showOnboarding = ((DataProvider.firstName ?? "").isEmpty ||
                                         (DataProvider.lastName ?? "").isEmpty ||
                                         (DataProvider.email ?? "").isEmpty)

    var body: some View {
        NavigationSplitView {
            if showOnboarding {
                OnboardingView {
                    showOnboarding = false
                }
            } else {
                HomeView()
            }
        } detail: {
            Text("Select an item")
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
