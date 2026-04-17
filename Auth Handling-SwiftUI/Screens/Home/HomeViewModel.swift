//
//  HomeViewModel.swift
//  Auth Handling-SwiftUI
//
//  Created by Joe Arias on 10/07/25.
//

import Combine
import SwiftUI

protocol HomeNavDelegate: AnyObject {
    func onLogoutTapped()
}

extension HomeView {
    
    class ViewModel: ObservableObject {
        let defaultText = "Tap Fetch Button to fetch secure data"
        
        @Published var infoText = ""
        
        @Published var showAlert = false
        var alertTitle = ""
        var alerMessage = ""
        
        weak var navDelegate: HomeNavDelegate?
        
        private let networkHandler: NetworkHandler
        private let tokenStorage: AccessTokenStorage
        
        init(networkHandler: NetworkHandler, tokenStorage: AccessTokenStorage) {
            self.networkHandler = networkHandler
            self.tokenStorage = tokenStorage
        }
    }
}

// MARK: - Actions
extension HomeView.ViewModel {
    
    func onResetInfoTextTapped() {
        infoText = defaultText
    }
    
    func onFetchSecureDataTapped() {
        let route = NetworkRoutes.fetchSecureData
        let method = route.method
        guard
            let url = route.url,
            let accessTokenString = tokenStorage.get()?.accessToken else {
            
            alertTitle = "Error"
            alerMessage = "Could not configure request"
            showAlert = true
            return
        }
        
        Task {
            do {
                let responseData = try await networkHandler.request(
                    url,
                    responseType: SecureFetchData.self,
                    httpMethod: method.rawValue,
                    accessToken: accessTokenString
                )
                
                await MainActor.run { [weak self] in
                    self?.infoText = responseData.message
                }
            } catch {
                await MainActor.run { [weak self] in
                    self?.infoText = error.localizedDescription
                }
            }
        }
    }
    
    func onLogountTapped() {
        navDelegate?.onLogoutTapped()
    }
}
