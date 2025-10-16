//
//  AuthService.swift
//  UI and UX 2
//
//  Created by Jericho Sanchez on 9/14/25.
//

import Foundation

class AuthService {
    func signIn(email: String, password: String) async throws -> String {
        try await Task.sleep(nanoseconds: 800_000_000)
        
        guard email.contains("@") && password.count >= 6 else {
            throw AuthError.invalidCredentials
        }
        
        return email.components(separatedBy: "@").first ?? "User"
    }
}

enum AuthError: Error {
    case invalidCredentials
    case networkError
}
