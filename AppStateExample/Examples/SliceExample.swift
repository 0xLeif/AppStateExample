import AppState
import SwiftUI

struct SliceExample: Example {
    var title: String { "Slice" }
    var description: String {
        """
        `@Slice` is a property wrapper that gives you read and write access to a specific property of a larger state object.

        This is useful when a view only needs to interact with a small part of a larger object. It helps to reduce the amount of state that a view needs to be aware of, making your code cleaner and more modular.
        """
    }

    // Create a "slice" of the 'user' state. This gives us
    // direct read and write access to the 'name' property.
    @Slice(\.user, \.name) var name: String

    // We also get the full user object to show how it's affected.
    @AppState(\.user) var user: User

    var body: some View {
        Form {
            Section("Slice Control") {
                // This TextField is bound to the 'name' slice.
                // Editing this will modify the 'name' property of the
                // 'user' object in the application's state.
                TextField("Username", text: $name)
            }

            Section("Full State Object") {
                Text("User object:")
                Text("  name: \(user.name)")
                Text("  isLoggedIn: \(user.isLoggedIn.description)")
            }

            Section("Information") {
                Text("Notice how changing the 'name' in the text field updates the 'user' object below. The `@Slice` property wrapper is directly modifying the original state.")
            }
        }
    }
}
