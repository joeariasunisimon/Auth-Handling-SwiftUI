//
//  AccessTokenStorage.swift
//  Auth Handling-SwiftUI
//
//  Created by Joe Arias on 10/07/25.
//

import Foundation
import Security

struct AccessTokenStorage {

    private let accountKey = "co.wawand.iOSAuthHandling.accessToken"

    @discardableResult
    func save(_ token: AccessToken) -> Bool {
        _ = delete()

        guard let data = try? JSONEncoder().encode(token) else {
            return false
        }

        let query: [CFString: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: accountKey,
            kSecValueData: data,
        ]

        let status = SecItemAdd(query as CFDictionary, nil)

        return status == errSecSuccess
    }

    func get() -> AccessToken? {
        let query: [CFString: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: accountKey,
            kSecMatchLimit: kSecMatchLimitOne,
            kSecReturnData: true,
        ]

        var item: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &item)
        guard status == errSecSuccess else {
            return nil
        }
        
        guard let data = item as? Data else {
            return nil
        }
        
        return try? JSONDecoder().decode(AccessToken.self, from: data)
    }

    @discardableResult
    func delete() -> Bool {
        let deleteQuery: [CFString: Any] = [
            kSecClass: kSecClassGenericPassword,
            kSecAttrAccount: accountKey,
        ]

        let status = SecItemDelete(deleteQuery as CFDictionary)

        return status == errSecSuccess
    }
}
