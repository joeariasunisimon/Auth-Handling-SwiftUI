//
//  EmailField.swift
//  Auth Handling-SwiftUI
//
//  Created by Joe Arias on 10/07/25.
//

import SwiftUI

struct EmailField: View {

    @Binding var value: String
    var placeholder: String = "Email"

    var body: some View {
        TextField(placeholder, text: $value)
            .textFieldStyle(DefaultTextFieldStyle())
            .textContentType(.emailAddress)
            .textInputAutocapitalization(.never)
    }
}

#Preview {
    VStack {
        EmailField(value: .constant("dd@mail.com"))
    }
}
