//
//  CalendarView.swift
//  Plank-Er
//
//  Created by eko prasetyo on 26/04/26.
//

import SwiftUI

struct CalendarView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedDate: Date = Date()
    @AppStorage("hasWorkedOutToday") private var hasWorkedOutToday: Bool = false
    
    // Dummy data - ganti dengan data plank session asli kamu
    var completedDates: Set<String> = []
    
    private var activeDates: Set<String> {
        var dates = completedDates
        if hasWorkedOutToday {
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            dates.insert(formatter.string(from: Date()))
        }
        return dates
    }
    
    private let calendar = Calendar.current
    private let columns = Array(repeating: GridItem(.flexible()), count: 7)
    private let weekDays = ["M", "T", "W", "T", "F", "S", "S"]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 32) {
                    ForEach(monthsToShow(), id: \.self) { monthDate in
                        MonthGrid(
                            monthDate: monthDate,
                            selectedDate: $selectedDate,
                            completedDates: activeDates
                        )
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)
                .padding(.bottom, 40)
            }
            .background(Color(.systemBackground))
            .navigationTitle(navigationTitle())
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .font(.title2)
//                            .foregroundStyle(.primary)
                    }
                    .tint(.primary)
                }
            }
        }
    }
    
    private func navigationTitle() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy"
        return formatter.string(from: selectedDate)
    }
    
    private func monthsToShow() -> [Date] {
        var months: [Date] = []
        
        // Mulai dari Januari 2026 hingga Desember 2026
        let startComponents = DateComponents(year: 2026, month: 1)
        let endComponents = DateComponents(year: 2026, month: 12)
        
        guard
            let startDate = calendar.date(from: startComponents),
            let endDate = calendar.date(from: endComponents)
        else { return [] }
        
        var current = startDate
        while current <= endDate {
            months.append(current)
            if let next = calendar.date(byAdding: .month, value: 1, to: current) {
                current = next
            } else { break }
        }
        
        return months
    }
}

// MARK: - Month Grid

struct MonthGrid: View {
    let monthDate: Date
    @Binding var selectedDate: Date
    let completedDates: Set<String>
    
    private let calendar = Calendar.current
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 0), count: 7)
    private let weekDays = ["M", "T", "W", "T", "F", "S", "S"]
    private let dateFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd"
        return f
    }()
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Month title
            Text(monthName())
                .font(.title2)
                .bold()
                .foregroundColor(.primary)
                .padding(.leading, 4)
            
            // Weekday headers
            HStack(spacing: 0) {
                ForEach(Array(weekDays.enumerated()), id: \.offset) { _, day in
                    Text(day)
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)
                        .frame(maxWidth: .infinity)
                }
            }
            
            // Days grid
            LazyVGrid(columns: columns, spacing: 8) {
                // Empty cells for offset
                ForEach(0..<startOffset(), id: \.self) { _ in
                    Color.clear.frame(height: 56)
                }
                
                // Day cells
                ForEach(daysInMonth(), id: \.self) { date in
                    DayCell(
                        date: date,
                        isSelected: isSameDay(date, selectedDate),
                        isToday: isSameDay(date, Date()),
                        isCompleted: completedDates.contains(dateFormatter.string(from: date))
                    ) {
                        selectedDate = date
                    }
                }
            }
        }
    }
    
    private func monthName() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM"
        return formatter.string(from: monthDate)
    }
    
    private func startOffset() -> Int {
        // Monday-based week (1=Mon ... 7=Sun)
        let weekday = calendar.component(.weekday, from: monthDate)
        // Convert Sunday=1 to Monday-based
        return (weekday + 5) % 7
    }
    
    private func daysInMonth() -> [Date] {
        guard let range = calendar.range(of: .day, in: .month, for: monthDate) else { return [] }
        return range.compactMap { day -> Date? in
            var components = calendar.dateComponents([.year, .month], from: monthDate)
            components.day = day
            return calendar.date(from: components)
        }
    }
    
    private func isSameDay(_ a: Date, _ b: Date) -> Bool {
        calendar.isDate(a, inSameDayAs: b)
    }
}

// MARK: - Day Cell

struct DayCell: View {
    let date: Date
    let isSelected: Bool
    let isToday: Bool
    let isCompleted: Bool
    let action: () -> Void
    
    private let calendar = Calendar.current
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                ZStack {
                    // Background
                    Circle()
                        .fill(isCompleted || isSelected ? Color(hex: "#FF5C04") : Color.gray.opacity(0.3))
                        .frame(width: 36, height: 36)
                    
                    // Day number
                    Text("\(calendar.component(.day, from: date))")
                        .font(.system(size: 14, weight: isCompleted || isSelected || isToday ? .bold : .regular))
                        .foregroundColor(isCompleted || isSelected ? .white : .primary.opacity(0.85))
                }
                
                // Dot indicator for today
                Circle()
                    .fill(isSelected ? Color(hex: "#FF5C04") : Color.clear)
                    .frame(width: 4, height: 4)
            }
        }
        .buttonStyle(.plain)
        .frame(height: 56)
    }
}

// MARK: - Preview

#Preview {
    CalendarView(
        completedDates: ["2026-04-10", "2026-04-15", "2026-04-20", "2026-04-23"]
    )
}
