//
//  RegisterViewModel.swift
//  Auth Handling-SwiftUI
//
//  Created by Joe Arias on 10/07/25.
//

import Combine
import SwiftUI

protocol RegisterNavDelegate: AnyObject {
    func onRegisterComplete()
    func onLoginTapped()
}

extension RegisterView {

    class ViewModel: ObservableObject {

        @Published var email = ""
        @Published var password = ""
        @Published var confirmPassword = ""

        @Published var showAlert = false
        var alertTitle = ""
        var alertMessage = ""
        var registrationSuccessful = false

        weak var navDelegate: RegisterNavDelegate?

        private let networkHandler: NetworkHandler

        init(networkHandler: NetworkHandler) {
            self.networkHandler = networkHandler
        }

    }
}

// MARK: - Actions
extension RegisterView.ViewModel {

    func onRegisterTapped() {
        guard !email.isEmpty,
            !password.isEmpty,
            !confirmPassword.isEmpty,
            password == confirmPassword
        else {
            alertTitle = "Field Error"
            alertMessage =
                "Please check that all information is correct and passwords match"
            showAlert = true
            return
        }

        let route = NetworkRoutes.register
        let method = route.method
        guard let url = route.url else {
            alertTitle = "Configuration Error"
            alertMessage = "Could not configure login request"
            showAlert = true
            return
        }

        let jsonDictionary = [
            "username": email,
            "password": password,
            "confirmPassword": confirmPassword,
        ]

        Task {
            do {
                _ = try await networkHandler.request(
                    url,
                    jsonDictionary: jsonDictionary,
                    httpMethod: method.rawValue
                )

                await MainActor.run { [weak self] in
                    self?.registrationSuccessful = true
                    self?.alertTitle = "Registration Successful"
                    self?.alertMessage = "You can now log in"
                    self?.showAlert = true
                }
            } catch {
                await MainActor.run {[weak self] in
                    self?.alertTitle = "Login Failed"
                    self?.alertMessage = error.localizedDescription
                    self?.showAlert = true
                }
            }
        }
    }

    func onLoginTapped() {
        navDelegate?.onLoginTapped()
    }
}
