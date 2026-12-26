//
//  CreateAccountView.swift
//  LOGINSIGNUPSPLASH_UI
//
//  Created by Abhisek Prusty on 22/12/26.
//

import SwiftUI

struct CreateAccountView: View {
    @Environment(\.dismiss) private var dismiss

    // Form State
    @State private var email: String = ""
    @State private var username: String = ""
    @State private var password: String = ""
    @State private var isPasswordVisible: Bool = false

    // Alert State
    @State private var showAlert: Bool = false
    @State private var alertTitle: String = ""
    @State private var alertMessage: String = ""

    // Soft pastel pink matched strictly to Screenshot 2026-12-22 at 11.13.43 PM.png
    private let softPink = Color(red: 0.99, green: 0.82, blue: 0.88)
    private let backCircleBg = Color(white: 0.85)

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height

            ZStack(alignment: .topLeading) {
                Color.white
                    .ignoresSafeArea()

                // 1. Two overlapping soft-pink circles (exact proportions from Screenshot 2026-12-22 at 11.13.43 PM.png)
                ZStack {
                    // Upper-left pink circle: sits cleanly below back button, right edge aligns near end of Email underline
                    Circle()
                        .fill(softPink)
                        .frame(width: w * 1.15, height: w * 1.15)
                        .position(x: w * 0.285, y: h * 0.34)

                    // Lower-right pink circle: sweeps behind Username, cuts into "Create" on Password, exits just under Sign Up
                    Circle()
                        .fill(softPink)
                        .frame(width: w * 1.24, height: w * 1.24)
                        .position(x: w * 0.84, y: h * 0.625)
                }
                .ignoresSafeArea()

                // 2. Main Foreground Layout
                VStack(alignment: .leading, spacing: 0) {
                    // Top Circular Back Button (sits on crisp white above the pink curve)
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 18, weight: .light))
                            .foregroundColor(.black.opacity(0.55))
                            .frame(width: 44, height: 44)
                            .background(Circle().fill(backCircleBg))
                    }
                    .buttonStyle(.plain)
                    .padding(.top, 10)
                    .padding(.leading, 22)

                    // Heading: "Create / Account :)"
                    Text("Create\nAccount :)")
                        .font(.system(size: 38, weight: .bold))
                        .foregroundColor(.black)
                        .lineSpacing(2)
                        .padding(.horizontal, 28)
                        .padding(.top, 42)

                    Spacer(minLength: 36)

                    // Underlined Input Fields
                    VStack(spacing: 42) {
                        SignUpUnderlinedField(
                            title: "Enter Email Id",
                            text: $email,
                            keyboardType: .emailAddress
                        )

                        SignUpUnderlinedField(
                            title: "Create Username",
                            text: $username,
                            keyboardType: .default
                        )

                        SignUpPasswordField(
                            title: "Create Password",
                            text: $password,
                            isVisible: $isPasswordVisible
                        )
                    }
                    .padding(.horizontal, 28)

                    Spacer(minLength: 32)

                    // Centered "Sign Up" Capsule Button
                    VStack {
                        Button {
                            handleSignUp()
                        } label: {
                            Text("Sign Up")
                                .font(.system(size: 24, weight: .medium))
                                .tracking(0.5)
                                .foregroundColor(.white)
                                .frame(width: w * 0.54, height: 56)
                                .background(Capsule().fill(Color.black))
                        }
                        .buttonStyle(.plain)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.bottom, max(geo.safeAreaInsets.bottom + 98, 128))
                }
                .frame(width: w, height: h, alignment: .topLeading)
            }
        }
        .navigationBarHidden(true)
        .alert(alertTitle, isPresented: $showAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(alertMessage)
        }
    }

    // MARK: - Form Validation
    private func handleSignUp() {
        let trimmedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedUsername = username.trimmingCharacters(in: .whitespacesAndNewlines)

        if trimmedEmail.isEmpty || trimmedUsername.isEmpty || password.isEmpty {
            triggerAlert(
                title: "Missing Details",
                message: "Please fill in your email ID, username, and password to create your account."
            )
            return
        }

        if !trimmedEmail.contains("@") || !trimmedEmail.contains(".") {
            triggerAlert(
                title: "Invalid Email",
                message: "Please enter a valid email address."
            )
            return
        }

        if password.count < 6 {
            triggerAlert(
                title: "Weak Password",
                message: "Please create a password with at least 6 characters."
            )
            return
        }

        triggerAlert(
            title: "Account Created!",
            message: "Welcome, \(trimmedUsername). Your account has been created successfully."
        )
    }

    private func triggerAlert(title: String, message: String) {
        alertTitle = title
        alertMessage = message
        showAlert = true
    }
}

// MARK: - Underlined Text Field
private struct SignUpUnderlinedField: View {
    let title: String
    @Binding var text: String
    var keyboardType: UIKeyboardType = .default

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 19, weight: .regular))
                .foregroundStyle(.black.opacity(0.55))

            TextField("", text: $text)
                .keyboardType(keyboardType)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled(true)
                .font(.system(size: 17))
                .foregroundStyle(.black)
                .padding(.bottom, 4)

            Rectangle()
                .fill(Color.black.opacity(0.75))
                .frame(height: 1)
        }
    }
}

// MARK: - Underlined Password Field with Eye Toggle
private struct SignUpPasswordField: View {
    let title: String
    @Binding var text: String
    @Binding var isVisible: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.system(size: 19, weight: .regular))
                .foregroundStyle(.black.opacity(0.55))

            HStack(spacing: 8) {
                if isVisible {
                    TextField("", text: $text)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled(true)
                        .font(.system(size: 17))
                        .foregroundStyle(.black)
                } else {
                    SecureField("", text: $text)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled(true)
                        .font(.system(size: 17))
                        .foregroundStyle(.black)
                }

                Button {
                    isVisible.toggle()
                } label: {
                    Image(systemName: isVisible ? "eye.slash" : "eye")
                        .font(.system(size: 16))
                        .foregroundStyle(.black.opacity(0.45))
                }
                .buttonStyle(.plain)
            }
            .padding(.bottom, 4)

            Rectangle()
                .fill(Color.black.opacity(0.75))
                .frame(height: 1)
        }
    }
}

// MARK: - Preview
#Preview {
    NavigationStack {
        CreateAccountView()
    }
}
