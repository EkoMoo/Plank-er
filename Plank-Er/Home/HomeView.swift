//
//  HomeView.swift
//  Plank-Er
//
//  Created by eko prasetyo on 24/04/26.
//

import SwiftUI

// MARK: - Model
struct DayProgress: Identifiable {
    let id = UUID()
    let day: Int
    let isActive: Bool
    let totalTime: String
    let correctPercentage: Double
    let hasData: Bool
}


struct HomeView: View {
    @State private var showPlankDuration = false
    @State private var showCalendar = false

    
    @AppStorage("savedTier") private var savedTierRaw: String = PlankTier.justStarting.rawValue
    private var currentTier: PlankTier {
        PlankTier(rawValue: savedTierRaw) ?? .justStarting
    }

    @AppStorage("hasWorkedOutToday") private var hasWorkedOutToday: Bool = false
    @AppStorage("todaysWorkoutDuration") private var todaysWorkoutDuration: Int = 0

    var days: [DayProgress] {
        let calendar = Calendar.current
        let today = Date()
        
        return (0..<7).reversed().map { offset in
            let date = calendar.date(byAdding: .day, value: -offset, to: today) ?? today
            let dayNumber = calendar.component(.day, from: date)
            
            // Indeks terakhir (offset == 0) adalah hari ini
            if offset == 0 {
                let m = todaysWorkoutDuration / 60
                let s = todaysWorkoutDuration % 60
                let formattedTime = String(format: "%02d:%02d", m, s)
                
                return DayProgress(
                    day: dayNumber,
                    isActive: hasWorkedOutToday,
                    totalTime: hasWorkedOutToday ? formattedTime : "00:00",
                    correctPercentage: hasWorkedOutToday ? 0.85 : 0.0,
                    hasData: hasWorkedOutToday
                )
            } else {
                return DayProgress(
                    day: dayNumber,
                    isActive: false,
                    totalTime: "00:00",
                    correctPercentage: 0.0,
                    hasData: false
                )
            }
        }
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            ScrollView {
                
                VStack(alignment: .center, spacing: 24) {

                    
                    HStack
                    {
                        Text("Summary")
                            .font(.largeTitle)
                            .bold()
                        
                        Spacer()

                    
                        Button {
                            showCalendar = true
                        } label: {
                            Image(systemName: "calendar")
                                .font(.title2)
                                .foregroundColor(.primary)
                        }
                    }
                    
                    .padding(.horizontal)
                    .padding(.top)

                    
                    Button {
                        showCalendar = true
                    } label: {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("This Weeks")
                                .font(.headline)
                                .padding(.horizontal)

                            HStack(spacing: 8) {
                                ForEach(days) { data in
                                    ZStack {
                                        Circle()
                                            .fill(data.isActive ? Color(hex: "#FF5C04") : Color.gray.opacity(0.3))
                                            .frame(width: 40, height: 40)
                                        Text("\(data.day)")
                                            .font(.subheadline)
                                            .bold()
                                            .foregroundColor(.white)
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                    .buttonStyle(.plain)

                   
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Your Progress")
                            .font(.headline)
                            .padding(.horizontal)

                        HStack(alignment: .bottom, spacing: 10) {
                            ForEach(days) { data in
                                VStack(spacing: 6) {
                                    
                                    Text(data.totalTime)
                                        .font(.caption2)
                                        .foregroundColor(data.hasData ? Color(hex: "#3BBFB5") : .gray)

                                    ZStack(alignment: .bottom) {
                                        
                                        RoundedRectangle(cornerRadius: 18)
                                            .fill(Color.gray.opacity(0.15))
                                            .frame(width: 36, height: 260)

                                        
                                        if data.hasData {
                                            RoundedRectangle(cornerRadius: 18)
                                                .fill(Color(hex: "#3BBFB5"))
                                                .frame(width: 36, height: max(260 * data.correctPercentage, 30))
                                                .overlay(
                                                    Text("\(Int(data.correctPercentage * 100))%")
                                                        .font(.caption2)
                                                        .bold()
                                                        .foregroundColor(.white)
                                                        .rotationEffect(.degrees(-90))
                                                        .offset(y: -20)
                                                    ,
                                                    alignment: .bottom
                                                )
                                        }
                                    }
                                }
                            }
                        }
                        .padding(.horizontal)
                    }

                }
                .navigationBarBackButtonHidden(true)
                .padding(18)
            }

            
            Button {
                showPlankDuration = true
            } label: {
                Text("Ready to plank")
                    .font(.headline)
                    .bold()
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(Color(hex: "#FF5C04"))
                    .clipShape(Capsule())
                    .padding(.horizontal, 24)
                    .padding(.bottom, 16)
            }
        }
        .background(Color(.systemBackground))
        .sheet(isPresented: $showPlankDuration) {
            PlankDuration(tier: currentTier)
        }
        .sheet(isPresented: $showCalendar) {
            CalendarView()
        }
    }
}



#Preview {
    HomeView()
}
