//
//  LocationService.swift
//  FinalProjLuca
//
//  Created by Luca Thomas Jungkeit on 5/9/26.
//


import Foundation
import CoreLocation

// Manages location permission and fetches the device's current coordinates.
@Observable
class LocationService: NSObject, CLLocationManagerDelegate {

    var currentLocation: CLLocation? = nil
    var authorizationStatus: CLAuthorizationStatus = .notDetermined
    var errorMessage: String? = nil

    private let manager = CLLocationManager()

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyKilometer // weather doesn't need precision
    }

    func requestLocation() {
        switch manager.authorizationStatus {
        case .notDetermined:
            manager.requestWhenInUseAuthorization()
        case .authorizedWhenInUse, .authorizedAlways:
            manager.requestLocation()
        case .denied, .restricted:
            errorMessage = "Location access denied. Enable it in Settings to see local weather."
        @unknown default:
            break
        }
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        currentLocation = locations.last
        errorMessage = nil
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        errorMessage = "Couldn't get your location."
        print("Location error: \(error)")
    }

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        authorizationStatus = manager.authorizationStatus
        // Automatically fetch location once permission is granted
        if manager.authorizationStatus == .authorizedWhenInUse ||
           manager.authorizationStatus == .authorizedAlways {
            manager.requestLocation()
        }
    }
}
