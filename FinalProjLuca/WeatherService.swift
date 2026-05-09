import Foundation

class WeatherService {
    
    func fetchWeather(latitude: Double, longitude: Double) async throws -> WeatherResponse {
        let urlString = """
        https://api.open-meteo.com/v1/forecast\
        ?latitude=\(latitude)\
        &longitude=\(longitude)\
        &current=temperature_2m,relative_humidity_2m,weather_code,windspeed_10m\
        &temperature_unit=fahrenheit\
        &wind_speed_unit=mph
        """

        guard let url = URL(string: urlString) else {
            throw WeatherError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw WeatherError.badResponse
        }

        return try JSONDecoder().decode(WeatherResponse.self, from: data)
    }
}

enum WeatherError: LocalizedError {
    case invalidURL
    case badResponse

    var errorDescription: String? {
        switch self {
        case .invalidURL:   return "Invalid request URL."
        case .badResponse:  return "Server returned an unexpected response."
        }
    }
}
