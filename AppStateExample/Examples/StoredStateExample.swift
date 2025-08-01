import AppState
import SwiftUI

struct StoredStateExample: Example {
    var title: String { "StoredState" }
    var description: String { "StoredState persists state using UserDefaults to ensure that values are saved across app launches." }

    @StoredState(\.userPreferences) var userPreferences: String

    var body: some View {
        VStack {
            Text("Preferences: \(userPreferences)")
            Button("Update Preferences") {
                userPreferences = "Updated Preferences"
            }
        }
    }
}
