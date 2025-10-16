//
//  ContentView.swift
//  Hello World 4
//
//  Created by Jericho Sanchez on 9/8/25.
//
import SwiftUI

struct ContentView: View {
    // your photo asset
    private let photoName = "79E68817-88D7-44B2-ACAC-76EA18B8E396_1_105_c"

    // simple state
    @State private var unblur = false
    @State private var showHello = false
    @State private var now = Date()

    // fixed info
    private let location = "Los Angeles, CA"
    private let weatherTemp = 75
    private let weatherSymbol = "sun.max.fill"
    private let weatherDesc = "Sunny"

    // mantras
    private let mantras = [
        "Start small, move fast.",
        "Done > perfect.",
        "Breathe. Then build.",
        "Clarity comes from making.",
        "One pixel at a time."
    ]

    private var timeString: String {
        let df = DateFormatter()
        df.dateStyle = .medium
        df.timeStyle = .short
        return df.string(from: now)
    }

    private var dailyMantra: String {
        let day = Calendar.current.ordinality(of: .day, in: .year, for: now) ?? 1
        return mantras[(day - 1) % mantras.count]
    }

    var body: some View {
        VStack(spacing: 16) {
            // Photo with overlays
            ZStack {
                Image(photoName)
                    .resizable()
                    .scaledToFit()
                    .cornerRadius(16)
                    .blur(radius: unblur ? 0 : 22)

                if showHello {
                    // TOP-LEFT: time + location
                    VStack(alignment: .leading, spacing: 6) {
                        Label(timeString, systemImage: "clock")
                        Label(location, systemImage: "mappin.and.ellipse")
                    }
                    .font(.caption.bold())
                    .padding(10)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 10))
                    .shadow(radius: 4)
                    .padding([.top, .leading], 12)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)

                    // BOTTOM-LEFT: weather + mantra
                    VStack(alignment: .leading, spacing: 8) {
                        Label("\(weatherTemp)° \(weatherDesc)", systemImage: weatherSymbol)
                            .font(.caption.bold())
                            .padding(.horizontal, 12)
                            .padding(.vertical, 8)
                            .background(.ultraThinMaterial, in: Capsule())
                            .shadow(radius: 4)

                        Text(dailyMantra)
                            .font(.footnote)
                            .foregroundStyle(.white)
                            .padding(10)
                            .background(.black.opacity(0.35), in: RoundedRectangle(cornerRadius: 10))
                    }
                    .padding()
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
                }
            }

            // Welcome pill
            if showHello {
                HStack(spacing: 8) {
                    Image(systemName: "globe")
                        .imageScale(.large)
                        .foregroundStyle(.tint)
                    Text("Welcome, Jericho")
                        .font(.title.bold())
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(Capsule().fill(.cyan.opacity(0.20)))
                .overlay(Capsule().stroke(.cyan, lineWidth: 1))
                .transition(.opacity.combined(with: .move(edge: .bottom)))
            }
        }
        .padding()
        .onAppear {
            withAnimation(.easeInOut(duration: 1.0)) { unblur = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                withAnimation(.easeInOut) { showHello = true }
            }
        }
        // live clock
        .onReceive(Timer.publish(every: 1, on: .main, in: .common).autoconnect()) { now = $0 }
        // >>> Added background (covers safe areas)
        .background(
            LinearGradient(colors: [.blue, .white.opacity(0.7)],
                           startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
        )
    }
}

#Preview { ContentView() }

