//
//  TextFieldView.swift
//  Vollmed
//
//  Created by Paulo Cerqueira on 13/05/2025.
//

import SwiftUI

enum TextFieldStyle: String, CaseIterable {
    case textField
    case secureField
}

struct TextFieldView: View {

    var placeholder: String
    var textFieldType: TextFieldStyle
    var keyboardType: UIKeyboardType
    var autoCorrection: Bool

    @Binding var text: String

    var body: some View {

        Group {
            if textFieldType == .textField {
                TextField(placeholder, text: $text)
            } else if textFieldType == .secureField {
                SecureField(placeholder, text: $text)
            }
        }
        .padding()
        .background(Color.gray.opacity(0.25))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .autocorrectionDisabled(autoCorrection)
        .keyboardType(keyboardType)

    }
}

#Preview {
    TextFieldView(
        placeholder: "Texto",
        textFieldType: .textField,
        keyboardType: .emailAddress,
        autoCorrection: true,
        text: .constant("text")
    )
}
