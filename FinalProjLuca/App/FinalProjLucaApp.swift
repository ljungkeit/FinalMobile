import SwiftUI
import SwiftData

@main
struct FinalProjLucaApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [Contact.self, CheckIn.self]) //gets teh data
    }
}
