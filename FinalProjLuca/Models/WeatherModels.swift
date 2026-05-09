//
//  WeatherModels.swift
//  FinalProjLuca
//
//  Created by Luca Thomas Jungkeit on 5/9/26.
//

import Foundation

// Matches the JSON structure returned by Open-Meteo API
struct WeatherResponse: Codable {
    let current: CurrentWeather
}

struct CurrentWeather: Codable {
    let temperature2m: Double
    let weatherCode: Int
    let windspeed10m: Double
    let relativeHumidity2m: Int

    enum CodingKeys: String, CodingKey {
        case temperature2m = "temperature_2m"
        case weatherCode = "weather_code"
        case windspeed10m = "windspeed_10m"
        case relativeHumidity2m = "relative_humidity_2m"
    }
}
