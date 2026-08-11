//
//  TripHelperMethod.swift
//  Test PlanGo
//
//  Created by STDCX_MACBOOK PRO 13 on 11/08/2026.
//

//
//  TripHelperMethod.swift
//  Test PlanGo
//

import Foundation

// Fungsi menyemak input termasuk pemilihan tarikh
func validateTripInput(title: String, destination: String, isStartSelected: Bool, isEndSelected: Bool) -> String {
    var statusString = ""
    
    if title.trimmingCharacters(in: .whitespaces).isEmpty {
        statusString = "Error: Sila masukkan Trip Title"
    }
    else if destination.trimmingCharacters(in: .whitespaces).isEmpty {
        statusString = "Error: Sila masukkan Destination"
    }
    else if !isStartSelected || !isEndSelected {
        statusString = "Error: Sila pilih Start Date dan End Date"
    }
    else {
        statusString = "Success: Trip berjaya dicipta!"
    }
    
    return statusString
}
