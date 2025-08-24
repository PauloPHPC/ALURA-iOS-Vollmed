//
//  TextComponentView.swift
//  Vollmed
//
//  Created by Paulo Cerqueira on 13/05/2025.
//

import SwiftUI

struct TextComponentView: View {

    var text: String
    var color: UIColor

    var body: some View {
        Text(text)
            .font(.title3)
            .foregroundStyle(Color(color))
            .bold()

    }
}

#Preview {
    TextComponentView(text: "Hello, World!", color: .accent)
}
