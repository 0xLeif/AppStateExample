import AppState
import SwiftUI

struct StateExample: Example {
    var title: String { "State" }
    var description: String {
        """
        `@State` is a property wrapper that provides read and write access to a value stored in your application's state.

        When the value changes, SwiftUI will automatically update any views that depend on it. This is the simplest way to manage a piece of state that is shared across your entire application.
        """
    }

    // Access the 'user' object from the application's state.
    // Any changes to this 'user' object will be automatically saved
    // and will cause any views that use it to be re-rendered.
    @AppState(\.user) var user: User

    var body: some View {
        Form {
            Section("User Information") {
                // The TextField has a binding to user.name.
                // When you type into the text field, the 'user.name'
                // property is updated directly.
                TextField("Username", text: $user.name)

                // The Toggle reads and writes to user.isLoggedIn.
                // Toggling the switch changes the value, and if the
                // value changes elsewhere, the toggle will update.
                Toggle("Is Logged In", isOn: $user.isLoggedIn)
            }

            Section("Live State") {
                Text("Hello, \(user.name)!")
                Text("Logged in: \(user.isLoggedIn ? "Yes" : "No")")
            }
        }
    }
}
