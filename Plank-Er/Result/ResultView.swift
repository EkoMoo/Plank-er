//
//  ResultView.swift
//  Plank-Er
//
//  Created by eko prasetyo on 24/04/26.
//

import SwiftUI

struct ResultView: View {
    let totalSeconds: Int
    @Environment(\.dismiss) private var dismiss
    
    private let score: Double = 0.75
    
    private var formattedTime: String {
        let m = totalSeconds / 60
        let s = totalSeconds % 60
        return String(format: "%02d : %02d", m, s)
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                
                VStack(spacing: 4) {
                    Text("Total time:")
                        .font(.body)
                        .foregroundColor(.primary)
                        .padding(.top, 38)
                    
                    Text(formattedTime)
                        .font(.system(size: 48, weight: .bold, design: .default))
                        .foregroundColor(.primary)
                }
                .padding(.bottom, 16)
                
                
                ZStack {
                    RoundedRectangle(cornerRadius: 42)
                        .fill(Color(uiColor: .systemGray6))
                    
                    VStack(spacing: 40) {
                        
                        ZStack {
                            
                            Circle()
                                .stroke(
                                    Color(uiColor: .systemGray4),
                                    style: StrokeStyle(lineWidth: 28, lineCap: .round)
                                )
                            
                            
                            Circle()
                                .trim(from: 0, to: score)
                                .stroke(
                                    Color(red: 3/255, green: 174/255, blue: 176/255),
                                    style: StrokeStyle(lineWidth: 28, lineCap: .round)
                                )
                                .rotationEffect(.degrees(-90))
                                .animation(.easeOut(duration: 1.0), value: score)
                            
                            
                            Text("\(Int(score * 100))%")
                                .font(.system(.largeTitle, weight: .bold))
                                .foregroundColor(Color(red: 3/255, green: 174/255, blue: 176/255))
                        }
                        .frame(width: 180, height: 180)
                        .padding(.top, 28)
                        
                        
                        Text("your plank form\nwas correct")
                            .font(.body)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.primary)
                            .padding(.bottom, 28)
                    }
                }
                .padding(.horizontal, 24)
                
                Spacer()
                
                
                NavigationLink(destination: HomeView().navigationBarBackButtonHidden(true)) {
                    Text("Back")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(width: 160, height: 52)
                        .background(Color(red: 3/255, green: 174/255, blue: 176/255), in: Capsule())
                }
                .padding(.top, 20)
            }
        }
    }
}

#Preview {
    ResultView(totalSeconds: 45)
}
