//
//  SessionViewModel.swift
//  UI and UX 2
//
//  Created by Jericho Sanchez on 9/14/25.
//

import SwiftUI

@MainActor
class SessionViewModel: ObservableObject {
    @Published var isAuthenticated: Bool = false
    @Published var currentUser: String? = nil
    @Published var isLoading: Bool = false
    
    private let authService = AuthService()
    
    func signIn(email: String, password: String) async {
        isLoading = true
        
        do {
            let user = try await authService.signIn(email: email, password: password)
            isAuthenticated = true
            currentUser = user
        } catch {
            print("Sign in failed: \(error)")
        }
        
        isLoading = false
    }
    
    func signOut() {
        isAuthenticated = false
        currentUser = nil
        UserDefaults.standard.set(false, forKey: "hasCompletedOnboarding")
    }
}
