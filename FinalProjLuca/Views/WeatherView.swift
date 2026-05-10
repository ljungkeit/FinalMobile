//
//  WeatherView.swift
//  FinalProjLuca
//
//  Created by Luca Thomas Jungkeit on 5/9/26.
//


import SwiftUI

struct WeatherView: View {

    @State private var viewModel = WeatherViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {

                if viewModel.isLoading {
                    Spacer()
                    ProgressView("Fetching weather...")
                    Spacer()

                } else if let error = viewModel.errorMessage {
                    Spacer()
                    VStack(spacing: 16) {
                        Image(systemName: "wifi.slash")
                            .font(.system(size: 60))
                            .foregroundStyle(.secondary)
                        Text("Couldn't Load Weather")
                            .font(.title2.bold())
                        Text(error)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                        Button("Try Again") {
                            Task { await viewModel.loadWeather() }
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    Spacer()

                } else if let weather = viewModel.weather {
                    Spacer()

                    // Location indicator
                    Label(
                        viewModel.locationService.currentLocation != nil ? "Using Your Location" : "Using Default Location",
                        systemImage: viewModel.locationService.currentLocation != nil ? "location.fill" : "location.slash"
                    )
                    .font(.caption)
                    .foregroundStyle(.secondary)

                    VStack(spacing: 8) {
                        Text("\(Int(weather.current.temperature2m))°F")
                            .font(.system(size: 64, weight: .thin))

                        Text(viewModel.weatherDescription(for: weather.current.weatherCode))
                            .font(.title3)
                            .foregroundStyle(.secondary)
                    }

                    HStack(spacing: 16) {
                        WeatherDetailCard(
                            icon: "humidity.fill",
                            label: "Humidity",
                            value: "\(weather.current.relativeHumidity2m)%"
                        )
                        WeatherDetailCard(
                            icon: "wind",
                            label: "Wind",
                            value: "\(Int(weather.current.windspeed10m)) mph"
                        )
                    }
                    .padding(.horizontal)

                    Spacer()

                    Button("Refresh") {
                        Task { await viewModel.loadWeather() }
                    }
                    .buttonStyle(.bordered)
                    .padding(.bottom, 32)
                }
            }
            .navigationTitle("Local Weather")
            .task {
                // Request location first, then load weather
                viewModel.locationService.requestLocation()
                await viewModel.loadWeather()
            }
        }
    }
}


struct WeatherDetailCard: View {
    let icon: String
    let label: String
    let value: String

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(.blue)
            Text(value)
                .font(.title3.bold())
            Text(label)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(.regularMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}
