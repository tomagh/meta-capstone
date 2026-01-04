//
//  OnboardingView.swift
//  Little Lemon Capstone
//
//  Created by Andrew Tomenko on 29.12.2025.
//

import SwiftUI

struct OnboardingView: View {
    @State var fullName: String = ""
    @State var email: String = ""
    
    @State var inputError: Error? = nil
    
    var onContinue: () -> Void

    var body: some View {
        NavigationView {
            VStack {
                BrandView()
                VStack(alignment: .leading) {
                    Text("Name *")
                    TextField("tilly", text: $fullName)
                        .textInputAutocapitalization(.words)
                        .autocorrectionDisabled()
                        .textFieldStyle(.roundedBorder)
                    
                    Text("Email *")
                    TextField("tillydoe@example.com", text: $email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .textFieldStyle(.roundedBorder)
                }
                .padding()
                
                Button("Sign in") {
                    guard let fullName = fullNameValid() else {
                        inputError = AppError.invalidUsername
                        return
                    }
                    
                    guard emailValid() else {
                        inputError = AppError.invalidEmail
                        return
                    }
                    
                    DataProvider.firstName = fullName.0
                    DataProvider.lastName = fullName.1
                    DataProvider.email = email
                    
                    onContinue()
                }
                .buttonStyle(.borderedProminent)
                

                Spacer()
            }
            .withLogoNavigation()
            .alert(
                "Error",
                isPresented: Binding(
                    get: { inputError != nil },
                    set: { _ in inputError = nil }
                )
            ) {
                Button("OK", role: .cancel) {
                    // TODO
                }
            } message: {
                Text(inputError?.localizedDescription ?? "Unknown error")
            }

        }
    }
    
    func fullNameValid() -> (String, String)? {
        let result = fullName.components(separatedBy: " ")
        guard result.count == 2 else {
            return nil
        }
        return (result[0], result[1])
    }

    func emailValid() -> Bool {
        !email.isEmpty
    }
}

#Preview {
    OnboardingView(onContinue: {})
        .withLogoNavigation()
}
