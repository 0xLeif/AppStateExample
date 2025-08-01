import AppState
import SwiftUI

struct StoredStateExample: Example {
    var title: String { "StoredState" }
    var description: String {
        """
        `@StoredState` is a property wrapper that persists a value in `UserDefaults`.

        This is useful for storing small pieces of data that need to be saved across app launches, like user settings. The value must be property-list compliant (e.g., `String`, `Int`, `Bool`, `Data`, `Date`, `URL`, `Array`, or `Dictionary`). For other types, you can conform them to `Codable`.
        """
    }

    // Access the 'theme' object from the application's state.
    // This value is stored in UserDefaults and will persist
    // between app launches.
    @StoredState(\.theme) var theme: Theme

    var body: some View {
        Form {
            Section("Theme Setting") {
                // The Picker is bound to the 'theme' state.
                // Changing the selection will update the value in
                // UserDefaults and trigger a view update.
                Picker("Theme", selection: $theme) {
                    ForEach(Theme.allCases) { theme in
                        Text(theme.rawValue).tag(theme)
                    }
                }
                .pickerStyle(.segmented)
            }

            Section("Live State") {
                Text("Current theme: \(theme.rawValue)")
            }

            Section("Information") {
                Text("This value is saved in UserDefaults. Try closing and reopening the app to see the value persist.")
            }
        }
    }
}
