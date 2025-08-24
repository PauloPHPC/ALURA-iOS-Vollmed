//
//  AuthenticationService.swift
//  Vollmed
//
//  Created by Paulo Cerqueira on 22/05/2025.
//

import Foundation

protocol AuthenticationServiceable {
    func logout() async -> Result<Bool?, RequestError>
}

struct AuthenticationService: HTTPClient, AuthenticationServiceable {
    func logout() async -> Result<Bool?, RequestError> {
        return await sendRequest(
            endpoint: AuthenticationEndpoint.logout,
            responseModel: nil
        )
    }

}
