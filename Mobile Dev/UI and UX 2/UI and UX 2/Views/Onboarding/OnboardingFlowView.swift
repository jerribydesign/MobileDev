//
//  OnboardingFlowView.swift
//  UI and UX 2
//
//  Created by Jericho Sanchez on 9/14/25.
//

import SwiftUI

struct OnboardingFlowView: View {
    @StateObject private var viewModel = OnboardingViewModel()
    
    let pages = [
        OnboardingPage(
            title: "See your circle",
            body: "A map-style view to spot who's nearby and who's visiting soon.",
            symbolName: "map"
        ),
        OnboardingPage(
            title: "Share plans fast",
            body: "Nudge friends with lightweight check-ins—no feeds, just signals.",
            symbolName: "paperplane"
        ),
        OnboardingPage(
            title: "Stay in the loop",
            body: "Auto-updates for travel, meetups, and city hops.",
            symbolName: "circle.hexagongrid"
        )
    ]
    
    var body: some View {
        ZStack {
            SpriteBackground()
                .ignoresSafeArea()
            
            VStack {
                HStack {
                    if !viewModel.isLastPage {
                        Button("Skip") {
                            HapticFeedback.impact(.light)
                            viewModel.skip()
                        }
                        .foregroundColor(AppColors.primary)
                    }
                    Spacer()
                }
                .padding()
                
                TabView(selection: $viewModel.currentPage) {
                    ForEach(0..<pages.count, id: \.self) { index in
                        OnboardingPageView(page: pages[index])
                            .tag(index)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .animation(.easeInOut, value: viewModel.currentPage)
                
                VStack(spacing: 24) {
                    PageIndicatorDots(
                        currentPage: viewModel.currentPage,
                        totalPages: viewModel.totalPages
                    )
                    
                    HStack(spacing: 20) {
                        if viewModel.isLastPage {
                            NavigationLink(destination: LoginView()) {
                                HStack {
                                    Text("Create Account")
                                    Image(systemName: "arrow.right")
                                }
                            }
                            .buttonStyle(PrimaryButtonStyle())
                            .onTapGesture {
                                HapticFeedback.impact(.medium)
                                viewModel.complete()
                            }
                        } else {
                            Button("Next") {
                                HapticFeedback.impact(.light)
                                viewModel.next()
                            }
                            .buttonStyle(PrimaryButtonStyle())
                        }
                    }
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 40)
            }
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
    }
}

struct OnboardingPage {
    let title: String
    let body: String
    let symbolName: String
}
