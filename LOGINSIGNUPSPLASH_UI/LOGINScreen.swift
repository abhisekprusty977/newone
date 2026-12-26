//
//  LOGINScreen.swift
//  LOGINSIGNUPSPLASH_UI
//
//  Created by Abhisek Prusty on 05/04/26.
//

import SwiftUI

struct LOGINScreen: View {
    @State private var username: String = ""
    @State private var password: String = ""
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.white.ignoresSafeArea()
                VStack {
                    Spacer()
                    Image("signin")
                        .resizable()
                        .scaledToFill()
                        .frame(width: .infinity)
                        .frame(height: 500)
                    
                }
                .ignoresSafeArea(edges: .bottom)
                
                VStack(alignment: .leading) {
//                    Button(action: {
//                        
//                    }) {
//                        Image(systemName: "chevron.left")
//                            .font(.system(size: 18, weight: .medium))
//                            .foregroundColor(.black.opacity(0.7))
//                            .frame(width: 44, height: 44)
//                            .background(Circle().fill(Color.black.opacity(0.08)))
//                    }
//                    .padding(.top, geo.safeAreaInsets.top - 60)
//                    .padding(.leading, -15)
                    
                    // Title
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Welcome Back!")
                            .font(.system(size: 36, weight: .bold))
                        
                        Text("Enter Your Username & Password")
                            .foregroundColor(.black.opacity(0.6))
                    }
                    .padding(.top, 30)
                    
                    Spacer()
                    
                    // Fields
                    VStack(spacing: 50) {
                        UnderlinedTextField(title: "Username", text: $username)
                        
                        UnderlinedSecureField(title: "Password", text: $password)
                    }
                    
                    Spacer().frame(height: 300)
                }
                .padding(.horizontal, 26)
                
                NavigationLink {
                    CreateAccountView()
                } label: {
                    Text("LOGIN")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.white)
                        .frame(width: geo.size.width * 0.6)
                        .frame(height: 56)
                        .background(Color.black)
                        .clipShape(Capsule())
                }
                .padding(.top, 150)
                .position(
                    x: geo.size.width / 2,
                    y: geo.size.height * 0.72
                )
                
                // ✅ FOOTER (PERFECT CENTER UNDER BUTTON)
                VStack(spacing: 6) {
           
                    Text("Forgotten Password?")
                        .foregroundColor(.black.opacity(0.6))
                    
                    Text("Or Create a New Account")
                        .foregroundColor(.black.opacity(0.5))
                }
                .padding(.top, 150)
                .position(
                    x: geo.size.width / 2,
                    y: geo.size.height * 0.80
                )
            }
        }
    }
}

// MARK: - Underlined Fields
private struct UnderlinedTextField: View {
    let title: String
    @Binding var text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 20, weight: .regular))
                .foregroundStyle(.black.opacity(0.65))

            TextField("", text: $text)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled(true)
                .font(.system(size: 17))
                .foregroundStyle(.black)
                .padding(.bottom, 8)

            Rectangle()
                .fill(Color.black.opacity(0.22))
                .frame(height: 1.2)
        }
    }
}

private struct UnderlinedSecureField: View {
    let title: String
    @Binding var text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 20, weight: .regular))
                .foregroundStyle(.black.opacity(0.65))

            SecureField("", text: $text)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled(true)
                .font(.system(size: 17))
                .foregroundStyle(.black)
                .padding(.bottom, 8)

            Rectangle()
                .fill(Color.black.opacity(0.22))
                .frame(height: 1.2)
        }
    }
}

#Preview {
    LOGINScreen()
}
