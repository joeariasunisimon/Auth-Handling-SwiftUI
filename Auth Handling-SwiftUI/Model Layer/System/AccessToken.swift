//
//  AccessToken.swift
//  Auth Handling-SwiftUI
//
//  Created by Joe Arias on 10/07/25.
//

import Foundation

struct AccessToken: Codable {
    var accessToken: String
    var refreshToken: String
    
    enum CodingKeys: String, CodingKey {
        case accessToken = "access"
        case refreshToken = "refresh"
    }
}
