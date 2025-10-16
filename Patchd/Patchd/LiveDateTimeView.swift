//
//  LiveDateTimeView.swift
//  Patchd
//
//  Created by Jericho Sanchez on 10/7/25.
//

import SwiftUI

struct LiveDateTimeView: View {
    @State private var currentTime = Date()
    @State private var timer: Timer?
    
    var body: some View {
        VStack {
            Text(timeString)
                .font(.system(size: 12, weight: .medium, design: .monospaced))
                .foregroundColor(.white)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Color.black.opacity(0.7))
                .cornerRadius(8)
            
            Text(locationString)
                .font(.system(size: 10, weight: .medium, design: .monospaced))
                .foregroundColor(.white)
                .padding(.horizontal, 12)
                .padding(.vertical, 4)
                .background(Color.black.opacity(0.7))
                .cornerRadius(6)
        }
        .onAppear {
            startTimer()
        }
        .onDisappear {
            timer?.invalidate()
        }
    }
    
    private var timeString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm:ss"
        return formatter.string(from: currentTime)
    }
    
    private var locationString: String {
        let timeZone = TimeZone.current
        let identifier = timeZone.identifier
        
        if let parts = identifier.components(separatedBy: "/").last {
            return parts.replacingOccurrences(of: "_", with: " ").uppercased()
        }
        
        return "UNKNOWN LOCATION"
    }
    
    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            currentTime = Date()
        }
    }
}
