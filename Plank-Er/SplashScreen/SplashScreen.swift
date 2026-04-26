//
//  SplashScreen.swift
//  PlankUr
//
//  Created by eko prasetyo on 13/04/26.
//

import SwiftUI

struct SplashScreen: View {

    @AppStorage("hasLaunchedBefore") private var hasLaunchedBefore: Bool = false

    @State private var isActive = false
    @State private var opacity = 0.5

    var body: some View {
        if isActive {

            
            if hasLaunchedBefore {
                HomeView()
            } else {
                Onboard1()
            }
        } else {

            ZStack {
                Color(red: 90/255, green: 178/255, blue: 178/255)
                    .ignoresSafeArea()

                VStack {
                    Image("Logo")
                        .resizable()
                        .frame(width: 100, height: 190)
                }
                
                .opacity(opacity)
            }
            .onAppear {
                withAnimation(.easeIn(duration: 1.0)) {
                    self.opacity = 1.0
                }

                // Setelah 2.5 detik, pindah ke Onboard atau Home
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                    withAnimation {
                        self.isActive = true
                    }
                }
            }
        }
    }
}

#Preview {
    SplashScreen()
}
