import AppState
import SwiftUI

struct ConstantExample: Example {
    var title: String { "Constant" }
    var description: String {
        """
        `@Constant` is a property wrapper that provides read-only access to a value in your application's state.

        This is useful when you want to display a value but ensure that it cannot be modified from the view. It's a lightweight way to access state without the overhead of a full binding.
        """
    }

    // Access the 'name' property of the 'user' object as a read-only value.
    @Constant(\.user, \.name) var name: String

    var body: some View {
        Form {
            Section("Live Value") {
                Text("Username: \(name)")
            }

            Section("Immutability") {
                Text("The `@Constant` property wrapper only provides a getter. Attempting to set the value will result in a compile-time error.")

                Text(
                    """
                    // This code will not compile:
                    Button("Change Name") {
                        // Cannot assign to property: 'name' is a get-only property
                        name = "New Name"
                    }
                    """
                )
                .font(.caption.monospaced())
            }
        }
    }
}
