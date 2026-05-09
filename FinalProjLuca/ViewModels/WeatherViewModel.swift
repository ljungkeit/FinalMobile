//
//  WeatherViewModel.swift
//  FinalProjLuca
//
//  Created by Luca Thomas Jungkeit on 5/9/26.
//


import Foundation

// Drives the Weather view
@Observable
class WeatherViewModel {

    // MARK: - State
    var weather: WeatherResponse? = nil
    var isLoading = false
    var errorMessage: String? = nil

    // Blacksburg, VA — will be replaced with real location in Step 8
    private let latitude = 37.2296
    private let longitude = -80.4139

    private let service = WeatherService()

    // Fetches weather and updates state. Safe to call from a SwiftUI task.
    func loadWeather() async {
        isLoading = true
        errorMessage = nil

        do {
            weather = try await service.fetchWeather(
                latitude: latitude,
                longitude: longitude
            )
        } catch {
            errorMessage = error.localizedDescription
            weather = nil
        }

        isLoading = false
    }
    // description based on WMO weather code
    func weatherDescription(for code: Int) -> String {
        switch code {
        case 0:          return "Clear Sky"
        case 1, 2, 3:   return "Partly Cloudy"
        case 45, 48:     return "Foggy"
        case 51, 53, 55: return "Drizzle"
        case 61, 63, 65: return "Rain"
        case 71, 73, 75: return "Snow"
        case 80, 81, 82: return "Rain Showers"
        case 95:         return "Thunderstorm"
        default:         return "Unknown Conditions"
        }
    }
}
