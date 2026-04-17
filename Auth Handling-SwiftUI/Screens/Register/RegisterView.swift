//
//  RegisterView.swift
//  Auth Handling-SwiftUI
//
//  Created by Joe Arias on 10/07/25.
//

import SwiftUI

struct RegisterView: View {

    @StateObject var viewModel: ViewModel

    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 0) {
                // Top spacer - 30% of screen height
                Color.clear
                    .frame(height: geometry.size.height * 0.30)

                // Form section
                VStack(spacing: 16) {
                    // Email field
                    EmailField(value: $viewModel.email)

                    // Password field
                    PasswordField(value: $viewModel.password)

                    // Confirm Password field
                    PasswordField(
                        value: $viewModel.confirmPassword,
                        placeholder: "Confirm Password"
                    )

                    // Submit button
                    Button("Submit") {
                        viewModel.onRegisterTapped()
                    }
                    .foregroundColor(.blue)
                    .font(.system(size: 16))
                    .padding(.top, 8)
                }
                .padding(.horizontal, 24)
                .frame(height: geometry.size.height * 0.35)

                // Middle spacer - flexible space
                Color.clear
                    .frame(height: geometry.size.height * 0.20)

                // Bottom login button
                Button("Login") {
                    viewModel.onLoginTapped()
                }
                .foregroundColor(.blue)
                .font(.system(size: 16))
                .frame(height: geometry.size.height * 0.10)

                // Bottom padding
                Color.clear
                    .frame(height: geometry.size.height * 0.05)
            }
        }
        .background(Color.white)
        .navigationTitle("Register")
        .ignoresSafeArea()
        .alert(viewModel.alertTitle, isPresented: $viewModel.showAlert) {
            Button("OK", role: .cancel) {
                if viewModel.registrationSuccessful {
                    viewModel.navDelegate?.onRegisterComplete()
                }
            }
        } message: {
            Text(viewModel.alertMessage)
        }
    }
}

#Preview {
    let viewModel = RegisterView.ViewModel(networkHandler: .init())
    RegisterView(viewModel: viewModel)
}
