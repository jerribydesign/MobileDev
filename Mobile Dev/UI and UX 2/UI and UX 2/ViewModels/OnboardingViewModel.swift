//
//  OnboardingViewModel.swift
//  UI and UX 2
//
//  Created by Jericho Sanchez on 9/14/25.
//

import SwiftUI

class OnboardingViewModel: ObservableObject {
    @Published var currentPage: Int = 0
    
    let totalPages = 3
    
    var isLastPage: Bool {
        currentPage == totalPages - 1
    }
    
    func next() {
        guard currentPage < totalPages - 1 else { return }
        withAnimation(.easeInOut(duration: 0.3)) {
            currentPage += 1
        }
    }
    
    func previous() {
        guard currentPage > 0 else { return }
        withAnimation(.easeInOut(duration: 0.3)) {
            currentPage -= 1
        }
    }
    
    func skip() {
        withAnimation(.easeInOut(duration: 0.3)) {
            currentPage = totalPages - 1
        }
    }
    
    func complete() {
        UserDefaults.standard.set(true, forKey: "hasCompletedOnboarding")
    }
}
