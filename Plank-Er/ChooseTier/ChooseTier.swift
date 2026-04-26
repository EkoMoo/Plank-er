//
//  ChooseTier.swift
//  Plank-Er
//
//  Created by eko prasetyo on 24/04/26.
//

import SwiftUI

enum PlankTier: String, CaseIterable {
    case justStarting = "Just starting"
    case gotThis      = "Got this"
    case coreGod      = "Core god"

    var tintColor: Color {
        switch self {
        case .justStarting: return Color(hex: "#3BBFB5")
        case .gotThis:      return Color(hex: "#2BA89E")
        case .coreGod:      return Color(hex: "#1A7A72")
        }
    }

    
    var recommendedDurations: [Int] {
        switch self {
        case .justStarting: return [15, 25, 35]   // 00:15 · 00:25 · 00:35
        case .gotThis:      return [45, 65, 85]   // 00:45 · 01:05 · 01:25
        case .coreGod:      return [105, 165, 225] // 01:45 · 02:45 · 03:45
        }
    }
}

struct ChooseTier: View {
    
    @AppStorage("savedTier") private var savedTierRaw: String = ""
    
    @AppStorage("hasLaunchedBefore") private var hasLaunchedBefore: Bool = false

    @State private var selectedTier: PlankTier? = nil
    @State private var animateButtons = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Spacer()

                VStack(spacing: 10) {
                    Text("Which plank tier\nare you on?")
                        .font(.largeTitle)
                        .bold()
                        .multilineTextAlignment(.center)
                        .foregroundColor(.primary)

                    Text("This helps us suggest the best\nplank duration for you")
                        .font(.body)
                        .multilineTextAlignment(.center)
                        .foregroundColor(Color(hex: "#8A8A8E"))
                }
                .padding(.bottom, 36)

                VStack(spacing: 16) {
                    ForEach(Array(PlankTier.allCases.enumerated()), id: \.element) { index, tier in
                        PlankTierButton(
                            tier: tier,
                            isSelected: selectedTier == tier,
                            animationDelay: Double(index) * 0.08
                        ) {
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.65)) {
                                selectedTier = tier
                            }
                        }
                        .opacity(animateButtons ? 1 : 0)
                        .offset(y: animateButtons ? 0 : 20)
                        .animation(
                            .easeOut(duration: 0.4).delay(Double(index) * 0.1),
                            value: animateButtons
                        )
                    }
                }
                .padding(.horizontal, 24)

                Spacer()

                NavigationLink(destination: {
                    HomeView()
                }) {
                    Text("Continue")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 54)
                        .background(
                            Capsule()
                                .fill(selectedTier != nil
                                      ? Color(hex: "#FF5C04")
                                      : Color.gray.opacity(0.4))
                        )
                }
                .disabled(selectedTier == nil)
                .simultaneousGesture(TapGesture().onEnded {
                    guard let tier = selectedTier else { return }
                    savedTierRaw = tier.rawValue   // simpan tier
                    
                    // Beri delay sedikit agar animasi geser NavigationLink selesai
                    // sebelum SplashScreen me-replace root view secara instan
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                        hasLaunchedBefore = true        // tandai onboarding selesai
                    }
                })
                .padding(.horizontal, 24)
                .padding(.bottom, 32)

            }
            .padding(.horizontal, 8)

            }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            animateButtons = true
        }
    }
}


struct PlankTierButton: View {
    let tier: PlankTier
    let isSelected: Bool
    let animationDelay: Double
    let action: () -> Void

    @State private var isPressed = false

    var body: some View {
        Button(action: action) {
            Text(tier.rawValue)
                .font(.headline)
                .bold()
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(
                    RoundedRectangle(cornerRadius: 28, style: .continuous)
                        .fill(tier.tintColor)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 28, style: .continuous)
                        .stroke(isSelected ? Color(hex: "#e2e2e2") : Color.clear, lineWidth: 5)
    
                )
                .scaleEffect(isPressed ? 0.97 : (isSelected ? 1.02 : 1.0))
        }
        .buttonStyle(PlainButtonStyle())
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in
                    withAnimation(.easeIn(duration: 0.08)) { isPressed = true }
                }
                .onEnded { _ in
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) { isPressed = false }
                }
        )
    }
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red:   Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

#Preview {
    ChooseTier()
}
