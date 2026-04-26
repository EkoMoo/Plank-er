import SwiftUI

struct TrackingCam: View {
    let totalSeconds: Int
    @Environment(\.dismiss) private var dismiss  // ← aktifkan ini

    @State private var remainingSeconds: Int
    @State private var elapsedSeconds: Int = 0
    @State private var hasStarted: Bool = false
    @State private var showInstruction: Bool = true
    @State private var navigateToResult = false
    @State private var timerTask: Task<Void, Never>? = nil

    init(totalSeconds: Int) {
        self.totalSeconds = totalSeconds
        _remainingSeconds = State(initialValue: totalSeconds)
    }

    private var displayTime: String {
        let t = hasStarted ? remainingSeconds : totalSeconds
        return String(format: "%02d : %02d", t / 60, t % 60)
    }

    var body: some View {
        ZStack {
            Color(.systemBackground).ignoresSafeArea()

            VStack(spacing: 0) {
                

                Text(displayTime)
                    .font(.system(size: 20, weight: .semibold, design: .rounded))
                    .foregroundColor(.white)
                    .padding(.vertical, 8)
                    .padding(.horizontal, 18)
                    .background(Color.gray.opacity(0.6))
                    .cornerRadius(10)
                    .padding(.top, 24)

                Spacer()

                Text(hasStarted ? "Timer will start once plank position is detected" : "Place your phone in landscape mode,\n1 meter away from your plank spot")
                    .font(.title3)
                    .bold()
                    .foregroundColor(Color(uiColor: .darkGray))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)
                    .opacity(showInstruction ? 1 : 0)
                    .animation(.easeInOut, value: hasStarted)
                    .animation(.easeInOut, value: showInstruction)

                Spacer()

                    ZStack {
                        Button {
                            startCountdown()
                        } label: {
                            Text("Ready")
                                .font(.system(size: 17, weight: .semibold, design: .rounded))
                                .foregroundColor(.white)
                                .frame(width: 140, height: 48)
                                .background(
                                    Capsule()
                                        .fill(Color(red: 3/255, green: 174/255, blue: 176/255))
                                )
                        }
                        .opacity(hasStarted ? 0 : 1)
                        .disabled(hasStarted)
                        

                    }
                    .animation(.easeInOut(duration: 0.3), value: hasStarted)
                    .padding(.bottom, 48)
                
            }
        }
        .navigationBarBackButtonHidden(true)
        .fullScreenCover(isPresented: $navigateToResult) {
            ResultView(totalSeconds: elapsedSeconds)
                .onDisappear {
                    dismiss()  // ← ketika ResultView ditutup, TrackingCam ikut dismiss ke Home
                }
        }
        .onDisappear {
            timerTask?.cancel()
        }
    }

    // MARK: - Timer Logic
    private func startCountdown() {
        hasStarted = true
        remainingSeconds = totalSeconds
        elapsedSeconds = 0
        
        Task {
            try? await Task.sleep(nanoseconds: 3_000_000_000)
            await MainActor.run {
                showInstruction = false
            }
        }

        timerTask = Task {
            var count = totalSeconds
            while count > 0 {
                try? await Task.sleep(nanoseconds: 1_000_000_000)
                if Task.isCancelled { return }
                count -= 1
                await MainActor.run {
                    remainingSeconds = count
                    elapsedSeconds = totalSeconds - count
                }
            }
            await MainActor.run {
                navigateToResult = true
            }
        }
    }
}

#Preview {
    TrackingCam(totalSeconds: 10)
}
