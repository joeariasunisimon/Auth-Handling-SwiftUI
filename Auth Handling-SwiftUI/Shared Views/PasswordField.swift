//
//  PasswordField.swift
//  Auth Handling-SwiftUI
//
//  Created by Joe Arias on 10/07/25.
//

import SwiftUI

struct PasswordField: View {

    @Binding var value: String
    var placeholder: String = "Password"

    var body: some View {
        SecureField(placeholder, text: $value)
            .textFieldStyle(DefaultTextFieldStyle())
            .textInputAutocapitalization(.never)
    }
}

#Preview {
    VStack {
        PasswordField(value: .constant("hello"))
    }
}
