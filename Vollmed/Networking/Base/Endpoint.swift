//
//  Endpoint.swift
//  Vollmed
//
//  Created by Paulo Cerqueira on 21/05/2025.
//

import Foundation

protocol Endpoint {
    var scheme: String { get }
    var host: String { get }
    var path: String { get }
    var method: RequestMethod { get }
    var header: [String: String]? { get }
    var body: [String: String]? { get }
}

extension Endpoint {
    var scheme: String {
        return "http"
    }
    var host: String {
        return "localhost"
    }
}
