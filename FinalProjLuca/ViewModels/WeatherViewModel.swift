import Foundation
import CoreLocation
@Observable
class WeatherViewModel {

    var weather: WeatherResponse? = nil
    var isLoading = false
    var errorMessage: String? = nil

    // Fallback coordinates — Blacksburg, VA
    private let defaultLatitude = 37.2296
    private let defaultLongitude = -80.4139

    private let service = WeatherService()
    let locationService = LocationService()

    func loadWeather() async {
        isLoading = true
        errorMessage = nil

        // Use real location if available, otherwise fall back to default
        let latitude = locationService.currentLocation?.coordinate.latitude ?? defaultLatitude
        let longitude = locationService.currentLocation?.coordinate.longitude ?? defaultLongitude

        do {
            weather = try await service.fetchWeather(latitude: latitude, longitude: longitude)
        } catch {
            errorMessage = error.localizedDescription
            weather = nil
        }

        isLoading = false
    }

    // different weather type by code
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
