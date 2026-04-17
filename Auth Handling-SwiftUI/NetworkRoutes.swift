//
//  NetworkRoutes.swift
//  Auth Handling-SwiftUI
//
//  Created by Joe Arias on 10/07/25.
//

import Foundation

enum NetworkRoutes {

    private static let baseURL = "http://127.0.0.1:8000/"

    case register
    case accessToken
    case fetchSecureData

    var url: URL? {
        var path: String
        switch self {
        case .register:
            path = NetworkRoutes.baseURL + "api/register"
        case .accessToken:
            path = NetworkRoutes.baseURL + "api/login"
        case .fetchSecureData:
            path = NetworkRoutes.baseURL + "api/welcome"
        }

        return URL(string: path)
    }
    
    var method: HttpMethod {
        switch self {
            case .register, .accessToken: .post
            case .fetchSecureData: .get
        }
    }
}
