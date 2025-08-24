//
//  RequestError.swift
//  Vollmed
//
//  Created by Paulo Cerqueira on 21/05/2025.
//

import Foundation

enum RequestError: Error {
    case decode
    case invalidURL
    case noResponse
    case unauthorized
    case unknown
    case custom(error: [String: Any]?)
    
    var customMessage: String {
        switch self {
        case .decode:
            return "Decode error"
        case .unauthorized:
            return "Unauthorized"
        case .custom(let errorData):
            
            if let jsonError = errorData?["error"] as? [String: Any] {
                let message = jsonError["message"] as? String ?? ""
                return message
            }
            return "Ops! Ocorreu um erro ao carregar as informações"
            
        default:
            return "Unknown error"
        }
    }
}
