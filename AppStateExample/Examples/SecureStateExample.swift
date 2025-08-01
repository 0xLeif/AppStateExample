import AppState
import SwiftUI

struct SecureStateExample: Example {
    var title: String { "SecureState" }
    var description: String { "SecureState stores sensitive data securely in the Keychain." }

    @SecureState(\.userToken) var userToken: String?

    var body: some View {
        VStack {
            if let token = userToken {
                Text("User token: \(token)")
            } else {
                Text("No token found.")
            }
            Button("Set Token") {
                userToken = "secure_token_value"
            }
        }
    }
}
