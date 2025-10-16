//
//  StatsView.swift
//  Personal App Test
//
//  Created by Jericho Sanchez on 9/24/25.
//

import SwiftUI

struct StatsView: View {
    @ObservedObject var doodleStore: DoodleStore
    
    var body: some View {
        VStack(spacing: 24) {
            // Header
            VStack(spacing: 8) {
                Text("Your Progress")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Keep creating, one doodle at a time")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .padding(.top)
            
            // Main Stats Card
            VStack(spacing: 20) {
                // Days of Growth
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("\(doodleStore.daysOfGrowth)")
                            .font(.system(size: 48, weight: .bold, design: .rounded))
                            .foregroundColor(.blue)
                        
                        Text("days of growth")
                            .font(.headline)
                            .foregroundColor(.primary)
                    }
                    
                    Spacer()
                    
                    Image(systemName: "calendar")
                        .font(.system(size: 40))
                        .foregroundColor(.blue)
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color(.systemGray6))
                )
                
                // Current Year
                HStack {
                    Text("Current Year")
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Spacer()
                    
                    Text("\(doodleStore.currentYear)")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.blue)
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color(.systemGray6))
                )
                
                // Streak Info
                if doodleStore.daysOfGrowth > 0 {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Current Streak")
                                .font(.headline)
                                .foregroundColor(.primary)
                            
                            Text("Keep it up!")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                        
                        Text("\(calculateStreak())")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.green)
                    }
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color(.systemGray6))
                    )
                }
            }
            .padding(.horizontal)
            
            // Motivational Message
            if doodleStore.daysOfGrowth == 0 {
                VStack(spacing: 12) {
                    Image(systemName: "pencil.circle.fill")
                        .font(.system(size: 50))
                        .foregroundColor(.blue)
                    
                    Text("Ready to start your journey?")
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Text("Draw your first doodle today and begin building your daily art practice")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color(.systemGray6))
                )
                .padding(.horizontal)
            } else {
                VStack(spacing: 12) {
                    Image(systemName: "star.circle.fill")
                        .font(.system(size: 50))
                        .foregroundColor(.yellow)
                    
                    Text("Amazing progress!")
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Text("You've created \(doodleStore.daysOfGrowth) doodles. Every drawing is a step forward in your creative journey.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color(.systemGray6))
                )
                .padding(.horizontal)
            }
            
            Spacer()
        }
        .navigationTitle("Stats")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func calculateStreak() -> Int {
        guard !doodleStore.doodles.isEmpty else { return 0 }
        
        let sortedDoodles = doodleStore.doodles.sorted { $0.date > $1.date }
        var streak = 0
        let calendar = Calendar.current
        var currentDate = Date()
        
        for doodle in sortedDoodles {
            if calendar.isDate(doodle.date, inSameDayAs: currentDate) {
                streak += 1
                currentDate = calendar.date(byAdding: .day, value: -1, to: currentDate) ?? currentDate
            } else {
                break
            }
        }
        
        return streak
    }
}

