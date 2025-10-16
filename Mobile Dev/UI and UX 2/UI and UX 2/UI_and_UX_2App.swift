//
//  UI_and_UX_2App.swift
//  UI and UX 2
//
//  Created by Jericho Sanchez on 9/14/25.
//

import SwiftUI

@main
struct WeaveApp: App {
    @StateObject private var sessionViewModel = SessionViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(sessionViewModel)
        }
    }
}
