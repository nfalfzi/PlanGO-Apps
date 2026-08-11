//
//  TripUIComponents.swift
//  Test PlanGo
//
//  Created by STDCX_MACBOOK PRO 13 on 11/08/2026.
//

//
//  TripInputComponents.swift
//  MyTeamApp
//

//
//  TripUIComponents.swift
//  Test PlanGo
//

import SwiftUI

// 1. Komponen untuk Tajuk (Icon Biru + Teks)
struct SectionHeaderView: View {
    var iconName: String
    var title: String
    var optionalText: String = ""
    
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: iconName)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.blue)
                .frame(width: 28, height: 28)
                .background(Color.blue.opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: 6))
            
            HStack(spacing: 4) {
                Text(title)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(.black)
                
                if !optionalText.isEmpty {
                    Text(optionalText)
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.gray.opacity(0.6))
                }
            }
        }
    }
}

// 2. Komponen Butang Stepper (+ / -) untuk Travellers
struct TravellersStepper: View {
    @Binding var count: Int
    
    var body: some View {
        HStack(spacing: 20) {
            Button(action: { if count > 1 { count -= 1 } }) {
                Image(systemName: "minus")
                    .foregroundColor(.black)
                    .fontWeight(.bold)
            }
            
            Text("\(count)")
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(.black)
            
            Button(action: { count += 1 }) {
                Image(systemName: "plus")
                    .foregroundColor(.black)
                    .fontWeight(.bold)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.3), lineWidth: 1))
    }
}

// 3. Komponen Butang Tarikh Baharu (Untuk Start Date & End Date)
struct DateInputButton: View {
    var placeholder: String
    @Binding var selectedDate: Date
    @Binding var isSelected: Bool
    @Binding var isShowingPicker: Bool
    
    var body: some View {
        Button(action: {
            isShowingPicker = true
        }) {
            HStack {
                Image(systemName: "calendar")
                    .foregroundColor(.blue)
                    .padding(6)
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(6)
                
                // Menukar teks bergantung pada status isSelected
                Text(isSelected ? formatDate(selectedDate) : placeholder)
                    .font(isSelected ? .system(size: 14, weight: .bold) : .caption)
                    .foregroundColor(isSelected ? .black : .gray)
                
                Spacer()
            }
            .padding(8)
            .background(Color.white)
            .cornerRadius(10)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.3), lineWidth: 1))
        }
    }
    
    // Fungsi kecil menukar Date kepada bentuk String (cth: 11 Aug 2026)
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMM yyyy"
        return formatter.string(from: date)
    }
}
