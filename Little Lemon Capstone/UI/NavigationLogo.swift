//
//  AppNavigationWrapper.swift
//  Little Lemon Capstone
//
//  Created by Andrew Tomenko on 29.12.2025.
//

import SwiftUI

#if false
struct AppNavigationWrapper<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        NavigationStack {
            content
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .principal) {
                        Image("littleLemonLogo")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 32)
                    }
                }
        }
    }
}
#endif

struct LogoNavigationModifier: ViewModifier {
    var profileButtonAction: (() -> Void)? = nil
    
    func body(content: Content) -> some View {
        content
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarBackground(Color(.systemBackground), for: .navigationBar)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Image("LittleLemonLogo")
                        .resizable()
                        .scaledToFit()
                        .frame(height: 32)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        profileButtonAction?()
                    } label: {
                        Image(systemName: "person.crop.circle")
                            .font(.system(size: 22))
                    }
                }
            }
    }
}

extension View {
    func withLogoNavigation(profileButtonAction: (() -> Void)? = nil) -> some View {
        self.modifier(LogoNavigationModifier(profileButtonAction: profileButtonAction))
    }
}

#Preview {
    NavigationStack {
        Text("Hello!")
            .withLogoNavigation()
    }
}
