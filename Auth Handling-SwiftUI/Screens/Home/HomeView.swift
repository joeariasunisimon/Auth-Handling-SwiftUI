//
//  HomeView.swift
//  Auth Handling-SwiftUI
//
//  Created by Joe Arias on 10/07/25.
//

import SwiftUI

struct HomeView: View {
    
    @StateObject var viewModel: ViewModel

    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 0) {
                // Top spacer - centers the content vertically
                Color.clear
                    .frame(height: geometry.size.height * 0.35)

                // Main content section
                VStack(spacing: 16) {
                    // Info Text
                    Text(viewModel.infoText)
                        .multilineTextAlignment(.center)
                        .font(.system(size: 18))
                        .foregroundColor(.black)

                    // Fetch Secure Data
                    Button("Fetch Secure Data") {
                        viewModel.onFetchSecureDataTapped()
                    }
                    .foregroundColor(.blue)
                    .font(.system(size: 16))

                    // Reset Text
                    Button("Reset Text") {
                        viewModel.onResetInfoTextTapped()
                    }
                    .foregroundColor(.blue)
                    .font(.system(size: 16))
                }
                .frame(height: geometry.size.height * 0.25)

                // Middle spacer - flexible space
                Color.clear
                    .frame(height: geometry.size.height * 0.25)

                // Bottom logout button
                Button("Logout") {
                    viewModel.onLogountTapped()
                }
                .foregroundColor(.blue)
                .font(.system(size: 16))
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .overlay(
                    RoundedRectangle(cornerRadius: 4)
                        .stroke(Color.blue, lineWidth: 1)
                )
                .frame(height: geometry.size.height * 0.08)

                // Bottom padding
                Color.clear
                    .frame(height: geometry.size.height * 0.07)
            }
        }
        .background(Color.white)
        .navigationTitle("Home")
        .navigationBarBackButtonHidden()
        .ignoresSafeArea()
        .alert(viewModel.alertTitle, isPresented: $viewModel.showAlert) {
            Button("OK", role: .cancel, action: {})
        }
    }
}

#Preview {
    let viewModel = HomeView.ViewModel(networkHandler: .init(), tokenStorage: .init())
    HomeView(viewModel: viewModel)
}
