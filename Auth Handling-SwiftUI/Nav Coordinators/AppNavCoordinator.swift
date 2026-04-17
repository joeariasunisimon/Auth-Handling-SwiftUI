//
//  AppNavCoordinator.swift
//  Auth Handling-SwiftUI
//
//  Created by Joe Arias on 10/07/25.
//

import Combine
import SwiftUI

enum ScreenPath: String, Identifiable {

    var id: String { return self.rawValue }

    case home
    case register
    case login
}

class AppNavCoordinator: ObservableObject {

    @Published var path = [ScreenPath]()

    var isLoggedIn: Bool {
        tokenStorage.get() != nil
    }

    let tokenStorage = AccessTokenStorage()
    let networkHandler = NetworkHandler()
    
    func logout() {
        tokenStorage.delete()
        path = []
    }

    @ViewBuilder
    func rootView() -> some View {
        if isLoggedIn {
            configureHomeView()
        } else {
            configureLoginView()
        }
    }
    
    @ViewBuilder
    func viewForScreen(_ screenPath: ScreenPath) -> some View {
        switch screenPath {
        case .home:
            configureHomeView()
        case .register:
            configureRegisterView()
        case .login:
            configureLoginView()
        }
    }
}

// MARK: - Configuration Views
private extension AppNavCoordinator {
    
    // MARK: - Home View Config
    func makeHomeViewModel() -> HomeView.ViewModel {
        let viewModel = HomeView.ViewModel(networkHandler: networkHandler, tokenStorage: tokenStorage)
        viewModel.navDelegate = self
        return viewModel
    }
    
    @ViewBuilder
    func configureHomeView() -> some View {
        HomeView(viewModel: self.makeHomeViewModel())
    }
    
    // MARK: - Register View Config
    func makeRegisterViewModel() -> RegisterView.ViewModel {
        let viewModel = RegisterView.ViewModel(networkHandler: networkHandler)
        viewModel.navDelegate = self
        return viewModel
    }
    
    @ViewBuilder
    func configureRegisterView() -> some View {
        RegisterView(viewModel: self.makeRegisterViewModel())
    }
    
    // MARK: - Login View Config
    func makeLoginViewModel() -> LoginView.ViewModel {
        let viewModel = LoginView.ViewModel(networkHandler: networkHandler, tokenStorage: tokenStorage)
        viewModel.navDelegate = self
        return viewModel
    }
    
    @ViewBuilder
    func configureLoginView() -> some View {
        LoginView(viewModel: self.makeLoginViewModel())
    }
}

// MARK: - Navigation Path Logic
extension AppNavCoordinator {
    
    var currentPage: ScreenPath? {
        path.last
    }
    
    var previousPage: ScreenPath? {
        guard path.count > 1 else { return nil }
        return path[path.count - 2]
    }
    
    func push(_ page: ScreenPath) {
        path.append(page)
    }
    
    func pop() {
        path.removeLast()
    }
}

// MARK: - HomeNavDelegate
extension AppNavCoordinator: HomeNavDelegate {
    
    func onLogoutTapped() {
        logout()
    }
    
    
}

// MARK: - RegisterNavDelegate
extension AppNavCoordinator: RegisterNavDelegate {
    
    func onLoginTapped() {
        path = []
    }
    
    func onRegisterComplete() {
        path = []
    }
}

// MARK: - LoginNavDelegate
extension AppNavCoordinator: LoginNavDelegate {
    
    func onRegisterTapped() {
        push(.register)
    }
    
    func onLoginSuccessful() {
        path = []
    }
    
    
}
