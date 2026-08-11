//
//  CreateNewTripView.swift
//  Test PlanGo
//
//  Created by STDCX_MACBOOK PRO 13 on 11/08/2026.
//

//
//  CreateNewTripView.swift
//  Test PlanGo
//

import SwiftUI

struct CreateNewTripView: View {
    
    @State private var tripTitleString = ""
    @State private var destinationString = ""
    @State private var descriptionString = ""
    @State private var selectedTripTypeString = "Choose trip type"
    @State private var travellersCount = 1
    @State private var validationResultString = ""
    
    // -- Pembolehubah Baharu Untuk Kalendar --
    @State private var startDate = Date()
    @State private var endDate = Date()
    @State private var isStartDateSelected = false
    @State private var isEndDateSelected = false
    @State private var showStartDatePicker = false
    @State private var showEndDatePicker = false
    
    let tripTypes = ["Vacation", "Business", "Backpacking", "Family"]

    var body: some View {
        VStack(spacing: 0) {
            
            CustomNavigationBar(title: "Create New Trip")
            
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    
                    Text("Fill in the details to create your trip")
                        .font(.footnote)
                        .foregroundColor(.gray)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .padding(.top, 5)
                    
                    // --- 1. Trip Title ---
                    VStack(alignment: .leading, spacing: 8) {
                        SectionHeaderView(iconName: "briefcase.fill", title: "Trip Title")
                        TextField("e.g. Japan Adventure", text: $tripTitleString)
                            .padding(12)
                            .background(Color.white)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.3), lineWidth: 1))
                    }
                    
                    // --- 2. Destination ---
                    VStack(alignment: .leading, spacing: 8) {
                        SectionHeaderView(iconName: "mappin.and.ellipse", title: "Destination")
                        TextField("e.g. Tokyo, Japan", text: $destinationString)
                            .padding(12)
                            .background(Color.white)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.3), lineWidth: 1))
                    }
                    
                    // --- 3. Tarikh (Start & End yang Berfungsi) ---
                    HStack(spacing: 15) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Start Date").font(.system(size: 14, weight: .bold))
                            
                            DateInputButton(
                                placeholder: "Select start date",
                                selectedDate: $startDate,
                                isSelected: $isStartDateSelected,
                                isShowingPicker: $showStartDatePicker
                            )
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("End Date").font(.system(size: 14, weight: .bold))
                            
                            DateInputButton(
                                placeholder: "Select end date",
                                selectedDate: $endDate,
                                isSelected: $isEndDateSelected,
                                isShowingPicker: $showEndDatePicker
                            )
                        }
                    }
                    
                    // --- 4. Travellers ---
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            SectionHeaderView(iconName: "person.2.fill", title: "Travellers")
                            Text("Number of people in this trip")
                                .font(.caption2)
                                .foregroundColor(.gray)
                        }
                        Spacer()
                        TravellersStepper(count: $travellersCount)
                    }
                    
                    // --- 5. Trip Type ---
                    VStack(alignment: .leading, spacing: 8) {
                        SectionHeaderView(iconName: "tag.fill", title: "Trip Type", optionalText: "(Optional)")
                        Menu {
                            ForEach(tripTypes, id: \.self) { type in
                                Button(type) { selectedTripTypeString = type }
                            }
                        } label: {
                            HStack {
                                Text(selectedTripTypeString)
                                    .foregroundColor(selectedTripTypeString == "Choose trip type" ? .gray : .black)
                                Spacer()
                                Image(systemName: "chevron.down").foregroundColor(.gray)
                            }
                            .padding(12).background(Color.white).cornerRadius(10)
                            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.3), lineWidth: 1))
                        }
                    }
                    
                    // --- 6. Description ---
                    VStack(alignment: .leading, spacing: 8) {
                        SectionHeaderView(iconName: "square.and.pencil", title: "Description", optionalText: "(Optional)")
                        ZStack(alignment: .bottomTrailing) {
                            TextEditor(text: $descriptionString)
                                .frame(height: 100)
                                .padding(8)
                                .background(Color.white)
                                .cornerRadius(10)
                                .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.3), lineWidth: 1))
                            
                            Text("\(descriptionString.count)/200")
                                .font(.caption2)
                                .foregroundColor(.gray)
                                .padding(12)
                        }
                    }
                    
                    if !validationResultString.isEmpty {
                        Text(validationResultString)
                            .font(.subheadline)
                            .fontWeight(.bold)
                            .foregroundColor(validationResultString.contains("Error") ? .red : .green)
                            .frame(maxWidth: .infinity, alignment: .center)
                    }
                    
                    // --- 7. Submit Button ---
                    Button(action: {
                        validationResultString = validateTripInput(
                            title: tripTitleString,
                            destination: destinationString,
                            isStartSelected: isStartDateSelected,
                            isEndSelected: isEndDateSelected
                        )
                    }) {
                        Text("Create Trip")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color(red: 0.1, green: 0.25, blue: 0.5))
                            .clipShape(Capsule())
                    }
                    .padding(.top, 10)
                    .padding(.bottom, 30)
                }
                .padding(.horizontal, 16)
            }
            .background(Color(red: 0.88, green: 0.94, blue: 0.99))
        }
        .navigationBarHidden(true)
        
        // POP-UP UNTUK START DATE
        .sheet(isPresented: $showStartDatePicker) {
            VStack {
                DatePicker("Pilih Tarikh Mula", selection: $startDate, displayedComponents: .date)
                    .datePickerStyle(.graphical)
                    .padding()
                
                Button("Done") {
                    isStartDateSelected = true
                    showStartDatePicker = false
                }
                .font(.headline)
                .padding()
            }
            .presentationDetents([.medium])
        }
        
        // POP-UP UNTUK END DATE
        .sheet(isPresented: $showEndDatePicker) {
            VStack {
                // Konfigurasi ini memastikan tarikh tamat tidak boleh sebelum tarikh mula
                DatePicker("Pilih Tarikh Tamat", selection: $endDate, in: startDate..., displayedComponents: .date)
                    .datePickerStyle(.graphical)
                    .padding()
                
                Button("Done") {
                    isEndDateSelected = true
                    showEndDatePicker = false
                }
                .font(.headline)
                .padding()
            }
            .presentationDetents([.medium])
        }
    }
}

#Preview {
    CreateNewTripView()
}
