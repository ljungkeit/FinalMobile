//
//  CheckIn.swift
//  FinalProjLuca
//
//  Created by Luca Thomas Jungkeit on 5/9/26.
//


import Foundation
import SwiftData

@Model
class CheckIn {
    var isSafe: Bool
    var timestamp: Date
    var message: String

    init(isSafe: Bool = false, timestamp: Date = .now, message: String = "") {
        self.isSafe = isSafe
        self.timestamp = timestamp
        self.message = message
    }
}