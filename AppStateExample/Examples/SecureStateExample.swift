import AppState
import SwiftUI

struct SecureStateExample: Example {
    var title: String { "SecureState" }
    var description: String {
        """
        `@SecureState` is a property wrapper that stores a value securely in the Keychain.

        This is the best place to store sensitive information, like user authentication tokens, as the data is encrypted on the device. Like `@StoredState`, the value must be property-list compliant.
        """
    }

    // Access the 'userToken' from the application's state.
    // This value is stored securely in the Keychain.
    @SecureState(\.userToken) var userToken: String?

    var body: some View {
        Form {
            Section("Authentication Status") {
                if let token = userToken {
                    Text("Logged In")
                        .foregroundColor(.green)
                    Text("Token: \(token)")
                        .lineLimit(1)
                        .truncationMode(.middle)
                } else {
                    Text("Logged Out")
                        .foregroundColor(.red)
                }
            }

            Section("Actions") {
                Button("Log In") {
                    // In a real app, you would get this token from a server.
                    userToken = "secret-token-\(UUID().uuidString)"
                }
                .disabled(userToken != nil)

                Button("Log Out") {
                    userToken = nil
                }
                .disabled(userToken == nil)
            }

            Section("Information") {
                Text("This value is stored in the Keychain. It will persist between app launches and is stored securely.")
            }
        }
    }
}
