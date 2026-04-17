//
//  LoginView.swift
//  Auth Handling-SwiftUI
//
//  Created by Joe Arias on 10/07/25.
//

import SwiftUI

struct LoginView: View {

    @StateObject var viewModel: ViewModel

    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 0) {
                ZStack {
                    Color.clear

                    Image("wawandco_logo")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(maxWidth: min(geometry.size.width * 0.6, 200))
                        .frame(maxHeight: geometry.size.height * 0.15)
                        .offset(y: 50)
                }
                .frame(height: geometry.size.height * 0.35)

                // Form section
                VStack(spacing: 16) {
                    // Email field
                    EmailField(value: $viewModel.email)

                    // Password field
                    PasswordField(value: $viewModel.password)

                    // Submit button
                    Button("Submit") {
                        viewModel.onLoginTapped()
                    }
                    .foregroundColor(.blue)
                    .font(.system(size: 16))
                }
                .padding(.horizontal, 24)
                .frame(height: geometry.size.height * 0.25)

                // Middle spacer - flexible space
                Color.clear
                    .frame(height: geometry.size.height * 0.25)

                // Bottom register button
                Button("Register") {
                    viewModel.onRegisterTapped()
                }
                .foregroundColor(.blue)
                .font(.system(size: 16))
                .frame(height: geometry.size.height * 0.1)

                // Bottom padding
                Color.clear
                    .frame(height: geometry.size.height * 0.05)
            }
        }
        .background(Color.white)
        .navigationTitle("Login")
        .ignoresSafeArea()
        .alert(viewModel.alertTitle, isPresented: $viewModel.showAlert) {
            Button("OK", role: .cancel, action: {})
        } message: {
            Text(viewModel.alertMessage)
        }
    }
}

#Preview {
    let viewModel = LoginView.ViewModel(
        networkHandler: .init(),
        tokenStorage: .init()
    )
    LoginView(viewModel: viewModel)
}
