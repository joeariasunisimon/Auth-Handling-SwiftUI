//
//  LoginViewModel.swift
//  Auth Handling-SwiftUI
//
//  Created by Joe Arias on 10/07/25.
//

import Combine
import SwiftUI

protocol LoginNavDelegate: AnyObject {
    func onRegisterTapped()
    func onLoginSuccessful()
}

extension LoginView {

    class ViewModel: ObservableObject {

        @Published var email: String = ""
        @Published var password: String = ""

        @Published var showAlert = false
        var alertTitle = ""
        var alertMessage = ""

        weak var navDelegate: LoginNavDelegate?

        private let networkHandler: NetworkHandler
        private let tokenStorage: AccessTokenStorage

        init(networkHandler: NetworkHandler, tokenStorage: AccessTokenStorage) {
            self.networkHandler = networkHandler
            self.tokenStorage = tokenStorage
        }

    }
}

// MARK: - Actions
extension LoginView.ViewModel {

    func onLoginTapped() {
        guard !email.isEmpty, !password.isEmpty else {
            alertTitle = "Missing Fields"
            alertMessage = "Please enter an email and password"
            showAlert = true
            return
        }
        
        let route = NetworkRoutes.accessToken
        let method = route.method
        guard let url = route.url else {
            alertTitle = "Configuration Error"
            alertMessage = "Could not configure login request"
            showAlert = true
            return
        }
        
        let jsonDictionary = [
            "username": email,
            "password": password
        ]
        
        Task {
            do {
                let accessToken = try await networkHandler.request(
                    url,
                    jsonDictionary: jsonDictionary,
                    responseType: AccessToken.self,
                    httpMethod: method.rawValue
                )
                
                tokenStorage.save(accessToken)
                
                await MainActor.run {[weak self] in
                    self?.navDelegate?.onLoginSuccessful()
                }
            }catch {
                await MainActor.run {[weak self] in
                    self?.alertTitle = "Login Failed"
                    self?.alertMessage = error.localizedDescription
                    self?.showAlert = true
                }
            }
        }
    }

    func onRegisterTapped() {
        navDelegate?.onRegisterTapped()
    }
}
