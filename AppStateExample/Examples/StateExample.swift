import AppState
import SwiftUI

struct StateExample: Example {
    var title: String { "State" }
    var description: String { "State allows you to define application-wide state that can be accessed and modified anywhere in your app." }

    @AppState(\.user) var user: User

    var body: some View {
        VStack {
            Text("Hello, \(user.name)!")
            Button("Log in") {
                user.isLoggedIn.toggle()
            }
        }
    }
}
