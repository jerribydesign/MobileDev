//
//  ContentView.swift
//  UI and UX 2
//
//  Created by Jericho Sanchez on 9/14/25.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var sessionViewModel: SessionViewModel
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    
    var body: some View {
        NavigationStack {
            Group {
                if !hasCompletedOnboarding {
                    TitleScreen()
                } else if sessionViewModel.isAuthenticated {
                    MainHomeView()
                } else {
                    LoginView()
                }
            }
        }
    }
}
