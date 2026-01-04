//
//  ProfileView.swift
//  Little Lemon Capstone
//
//  Created by Andrew Tomenko on 03.01.2026.
//

import SwiftUI

struct ProfileView: View {
    
    var backButtonAction: (() -> Void)?
    
    @State var firstName: String = DataProvider.firstName ?? ""
    @State var lastName: String = DataProvider.lastName ?? ""
    @State var email: String = DataProvider.email ?? ""
    @AppStorage("accountPhone") var phone: String = ""
    
    @AppStorage("orderStatuses") var orderStatuses: Bool = true
    @AppStorage("passwordChanges") var passwordChanges: Bool = true
    @AppStorage("specialOffers") var specialOffers: Bool = true
    @AppStorage("newsLetters") var newsLetters: Bool = true

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 20) {
                HStack {
                    Text("Personal Information")
                        .font(.system(size: 20, weight: .semibold))
                    Spacer()
                }
                
                VStack(alignment: .leading) {
                    BrandText("Avatar")
                    HStack {
                        Image(systemName: "person.crop.circle")
                            .font(.system(size: 44))
                        
                        Button {
                            //
                        } label: {
                            Text("Change")
                        }
                        .buttonStyle(.bordered)
                        .tint(.brandGreen)
                        .padding()
                        
                        Button(role: .destructive) {
                            //
                        } label: {
                            Text("Remove")
                        }
                        .buttonStyle(.bordered)
                        .buttonBorderShape(.roundedRectangle)
                    }
                }
                
                VStack(alignment: .leading) {
                    BrandText("First Name")
                        .foregroundStyle(.colorBrandGreen)
                    TextField("tilly", text: $firstName)
                        .textInputAutocapitalization(.words)
                        .autocorrectionDisabled()
                        .textFieldStyle(.roundedBorder)
                }
                
                
                VStack(alignment: .leading) {
                    BrandText("Last Name")
                        .foregroundStyle(.colorBrandGreen)
                    TextField("doe", text: $lastName)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .textFieldStyle(.roundedBorder)
                }

                VStack(alignment: .leading) {
                    BrandText("Email")
                        .foregroundStyle(.colorBrandGreen)
                    TextField("tillydoe@example.com", text: $email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .textFieldStyle(.roundedBorder)
                }

                VStack(alignment: .leading) {
                    BrandText("Phone Number")
                    TextField("+44 (012) 1234567", text: $phone)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .textFieldStyle(.roundedBorder)
                }
                
                VStack(alignment: .leading, spacing: 16) {
                    BrandCheckbox(isChecked: $orderStatuses, title: "Order statuses")
                    BrandCheckbox(isChecked: $passwordChanges, title: "Password changes")
                    BrandCheckbox(isChecked: $specialOffers, title: "Special offers")
                    BrandCheckbox(isChecked: $newsLetters, title: "Newsletters")
                }

                Spacer()
            }
            .padding()
            .withLogoNavigation()
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {
                        backButtonAction?()
                    } label: {
                        Image(systemName: "chevron.left")
                    }
                    .buttonStyle(.bordered)
                    .buttonBorderShape(.circle)
                }
            }
        }
    }
}

#Preview {
    ProfileView()
}
