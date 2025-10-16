//
//  MainHomeView.swift
//  UI and UX 2
//
//  Created by Jericho Sanchez on 9/14/25.
//

import SwiftUI

struct MainHomeView: View {
    @EnvironmentObject var sessionViewModel: SessionViewModel
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = true
    
    var body: some View {
        ZStack {
            ZStack {
                LinearGradient(
                    colors: [
                        AppColors.background,
                        AppColors.primary.opacity(0.05)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack {
                    HStack {
                        Spacer()
                        Circle()
                            .fill(AppColors.accent.opacity(0.1))
                            .frame(width: 100, height: 100)
                            .offset(x: 20, y: -20)
                    }
                    Spacer()
                    HStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(AppColors.primary.opacity(0.08))
                            .frame(width: 80, height: 80)
                            .offset(x: -30, y: 20)
                        Spacer()
                    }
                }
            }
            
            VStack(spacing: 40) {
                VStack(spacing: 16) {
                    Text("Welcome, Jericho!")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                    
                    Text("You're all set up and ready to weave.")
                        .font(.title3)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                .padding(.top, 60)
                
                Spacer()
                
                VStack(spacing: 24) {
                    VStack(spacing: 16) {
                        FeatureCard(
                            icon: "map",
                            title: "Your Circle",
                            description: "See who's around"
                        )
                        
                        FeatureCard(
                            icon: "paperplane",
                            title: "Quick Share",
                            description: "Send a signal"
                        )
                        
                        FeatureCard(
                            icon: "bell.badge",
                            title: "Updates",
                            description: "Stay in the loop"
                        )
                    }
                }
                
                Spacer()
                
                Button("Log Out") {
                    HapticFeedback.impact(.light)
                    sessionViewModel.signOut()
                    hasCompletedOnboarding = false
                }
                .foregroundColor(AppColors.primary)
                .font(.body)
                .padding(.bottom, 40)
            }
            .padding(.horizontal, 40)
        }
        .navigationBarHidden(true)
    }
}

struct FeatureCard: View {
    let icon: String
    let title: String
    let description: String
    
    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(AppColors.primary.opacity(0.1))
                    .frame(width: 48, height: 48)
                
                Image(systemName: icon)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundColor(AppColors.primary)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.secondary)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(.ultraThinMaterial)
                .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 2)
        )
    }
}
