//
//  CheckInViewModel.swift
//  FinalProjLuca
//
//  Created by Luca Thomas Jungkeit on 5/9/26.
//


import Foundation
import SwiftData

@Observable
class CheckInViewModel {


    // Controls the optional message sheet
    var showingMessageSheet = false
    var draftMessage = ""

    // Formatted timestamp string for display
    func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }

    // Marks the user as safe with an optional message
    func checkIn(message: String, context: ModelContext) {
        let newCheckIn = CheckIn(
            isSafe: true,
            timestamp: .now,
            message: message
        )
        context.insert(newCheckIn)
        showingMessageSheet = false
        draftMessage = ""
    }

    // Clears the most recent check in 
    func clearCheckIn(_ checkIn: CheckIn, context: ModelContext) {
        context.delete(checkIn)
    }
}
