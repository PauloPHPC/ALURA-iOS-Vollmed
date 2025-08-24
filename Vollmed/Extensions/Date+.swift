//
//  Date+.swift
//  Vollmed
//
//  Created by Paulo Cerqueira on 20/03/2025.
//

import Foundation

extension Date {
    
    func ConvertToString() -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSZ" //Z representa o deslocamento do fuso horario
        return dateFormatter.string(from: self)
    }
}
