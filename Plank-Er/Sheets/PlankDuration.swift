//
//  PlankDuration.swift
//  Plank-Er
//
//  Created by eko prasetyo on 24/04/26.
//

import SwiftUI

struct PlankDuration: View {

    let tier: PlankTier

    @State private var selectedPreset: Int? = nil
    @State private var minutes: Int = 0
    @State private var seconds: Int = 0
    @State private var showTracking = false
    @AppStorage("hasWorkedOutToday") private var hasWorkedOutToday = false
    @AppStorage("todaysWorkoutDuration") private var todaysWorkoutDuration = 0

    private var presets: [Int] { tier.recommendedDurations }
    private var customSeconds: Int { minutes * 60 + seconds }
    private var totalSeconds: Int { selectedPreset ?? customSeconds }
    private var canStart: Bool { totalSeconds > 0 }

    var body: some View {
        VStack(spacing: 0) {

            Spacer()
            Spacer()


            Text("Plank Duration")
                .font(.title)
                .bold()
                .padding(.top, 32)
                .padding(.bottom, 22)


            HStack(spacing: 10) {
                ForEach(presets, id: \.self) { preset in
                    PresetPill(
                        label: formatTime(preset),
                        isSelected: selectedPreset == preset
                    ) {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.65)) {
                            selectedPreset = preset
                            minutes = 0
                            seconds = 0
                        }
                    }
                }
            }
            .padding(.horizontal, 20)


            Text("or")
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundStyle(.secondary)
                .padding(.bottom, -10)
                .padding(.top, 22)


            HStack(spacing: 65) {
                Text("Set timer")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundStyle(.primary)

                
                HStack(spacing:0) {
                    Picker("", selection: $minutes) {
                        ForEach(0..<60) { m in
                            Text(String(format: "%02d", m)).tag(m)
                        }
                    }
                    .pickerStyle(.wheel)
                    .frame(width: 80, height: 100)
                    .clipped()
                    .onChange(of: minutes) { _, _ in
                        withAnimation { selectedPreset = nil }
                    }

                    Text(":")
                        .font(.system(size: 22, weight: .bold))


                    Picker("", selection: $seconds) {
                        ForEach(0..<60) { s in
                            Text(String(format: "%02d", s)).tag(s)
                        }
                    }
                    .pickerStyle(.wheel)
                    .frame(width: 80, height: 100)
                    .clipped()
                    .onChange(of: seconds) { _, _ in
                        withAnimation { selectedPreset = nil }
                    }
                }
            }
            .padding(.horizontal, 24)

            Spacer(minLength: 20)

            Button {
                todaysWorkoutDuration = totalSeconds
                hasWorkedOutToday = true
                showTracking = true
            } label: {
                Text("Start")
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 54)
                    .background(
                        RoundedRectangle(cornerRadius: 28, style: .continuous)
                            .fill(canStart ? tier.tintColor : Color.gray.opacity(0.4))
                    )
            }
            .disabled(!canStart)
            .padding(.horizontal, 24)
            .padding(.bottom, 32)
        }
        .background(Color(.systemBackground))
        .presentationDetents([.height(380)])
        .presentationDragIndicator(.visible)
        .fullScreenCover(isPresented: $showTracking) {
            TrackingCam(totalSeconds: totalSeconds)
        }
    }

    private func formatTime(_ totalSeconds: Int) -> String {
        String(format: "%02d:%02d", totalSeconds / 60, totalSeconds % 60)
    }
}

private struct PresetPill: View {
    let label: String
    let isSelected: Bool
    let action: () -> Void

    @State private var isPressed = false

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.subheadline)
                .bold()
                .foregroundColor(isSelected ? .white : .secondary)
                .frame(maxWidth: .infinity)
                .frame(height: 52)
                .background(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(isSelected ? Color(hex: "#3BBFB5") : Color.secondary.opacity(0.3))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .stroke(Color.white.opacity(isSelected ? 0.45 : 0), lineWidth: 2)
                )
                .scaleEffect(isPressed ? 0.94 : (isSelected ? 1.04 : 1.0))
                .animation(.spring(response: 0.25, dampingFraction: 0.6), value: isSelected)
        }
        .buttonStyle(.plain)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in withAnimation(.easeIn(duration: 0.07)) { isPressed = true } }
                .onEnded   { _ in withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) { isPressed = false } }
        )
    }
}

// MARK: - Preview
#Preview {
    Color.gray.opacity(0.2).ignoresSafeArea()
        .sheet(isPresented: .constant(true)) {
            PlankDuration(tier: .justStarting)
        }
}
