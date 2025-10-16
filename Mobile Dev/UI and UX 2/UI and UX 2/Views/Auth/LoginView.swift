//
//  LoginView.swift
//  UI and UX 2
//
//  Created by Jericho Sanchez on 9/14/25.
//

import SwiftUI

struct LoginView: View {
    @EnvironmentObject var sessionViewModel: SessionViewModel
    
    @State private var email = ""
    @State private var password = ""
    @State private var showError = false
    @State private var errorMessage = ""
    
    private var isFormValid: Bool {
        !email.isEmpty && email.contains("@") && password.count >= 6
    }
    
    var body: some View {
        ZStack {
            SpriteBackground()
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 32) {
                    Spacer(minLength: 60)
                    
                    VStack(spacing: 16) {
                        Text("Welcome back")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        Text("Sign in to your account")
                            .font(.title3)
                            .foregroundColor(.secondary)
                    }
                    
                    VStack(spacing: 24) {
                        VStack(spacing: 16) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Email")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                
                                TextField("Enter your email", text: $email)
                                    .textFieldStyle(CustomTextFieldStyle())
                                    .textContentType(.emailAddress)
                                    .keyboardType(.emailAddress)
                                    .autocapitalization(.none)
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Password")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                
                                SecureField("Enter your password", text: $password)
                                    .textFieldStyle(CustomTextFieldStyle())
                                    .textContentType(.password)
                            }
                        }
                        
                        if showError {
                            Text(errorMessage)
                                .foregroundColor(.red)
                                .font(.caption)
                        }
                        
                        Button(action: signIn) {
                            HStack {
                                if sessionViewModel.isLoading {
                                    ProgressView()
                                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                        .scaleEffect(0.8)
                                } else {
                                    Text("Sign In")
                                        .fontWeight(.semibold)
                                }
                            }
                        }
                        .buttonStyle(PrimaryButtonStyle())
                        .disabled(!isFormValid || sessionViewModel.isLoading)
                        .onTapGesture {
                            if isFormValid {
                                HapticFeedback.impact(.medium)
                            }
                        }
                    }
                    .padding(.horizontal, 40)
                    
                    Button("Create Account") {
                        errorMessage = "Create account feature coming soon!"
                        showError = true
                    }
                    .foregroundColor(AppColors.primary)
                    
                    #if DEBUG
                    Button("🚀 Debug: Fast Login") {
                        email = "test@example.com"
                        password = "password123"
                        signIn()
                    }
                    .font(.caption)
                    .foregroundColor(.orange)
                    #endif
                    
                    Spacer(minLength: 40)
                }
            }
        }
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func signIn() {
        // Bypass authentication - always succeed
        sessionViewModel.isAuthenticated = true
        sessionViewModel.currentUser = "Test User"
        UserDefaults.standard.set(true, forKey: "hasCompletedOnboarding")
    }
            
        }
    

