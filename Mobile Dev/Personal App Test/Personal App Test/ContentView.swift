//
//  ContentView.swift
//  Personal App Test
//
//  Created by Jericho Sanchez on 9/24/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var doodleStore = DoodleStore()
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            // Main Mural View
            NavigationView {
                MuralView(doodleStore: doodleStore)
            }
            .tabItem {
                Image(systemName: "grid.circle")
                Text("Mural")
            }
            .tag(0)
            
            // Drawing View
            NavigationView {
                DrawingView(doodleStore: doodleStore)
            }
            .tabItem {
                Image(systemName: "pencil.circle")
                Text("Draw")
            }
            .tag(1)
            
            // Stats View
            NavigationView {
                StatsView(doodleStore: doodleStore)
            }
            .tabItem {
                Image(systemName: "chart.bar")
                Text("Stats")
            }
            .tag(2)
        }
        .accentColor(.blue)
    }
}

#Preview {
    ContentView()
}
