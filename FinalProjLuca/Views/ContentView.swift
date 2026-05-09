import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            ContactsListView()
                .tabItem {
                    Label("Contacts", systemImage: "person.2.fill")
                }

            CheckInView()
                .tabItem {
                    Label("Check In", systemImage: "checkmark.shield.fill")
                }

            WeatherView()
                .tabItem {
                    Label("Weather", systemImage: "cloud.sun.fill")
                }

            Text("Notifications placeholder")
                .tabItem {
                    Label("Alerts", systemImage: "bell.fill")
                }
        }
    }
}
