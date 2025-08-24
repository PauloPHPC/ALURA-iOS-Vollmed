//
//  UIApplication+.swift
//  Vollmed
//
//  Created by Paulo Cerqueira on 27/05/2025.
//

import UIKit

extension UIApplication {
    var getkeyWindow: UIWindow? {
        return self.connectedScenes
            .filter { $0.activationState == .foregroundActive }
            .first(where: {$0 is UIWindowScene})
            .flatMap({$0 as? UIWindowScene})?.windows
            .first(where: \.isKeyWindow)
    }
}
