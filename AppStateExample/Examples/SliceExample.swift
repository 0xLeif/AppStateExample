import AppState
import SwiftUI

struct SliceExample: Example {
    var title: String { "Slice" }
    var description: String { "Slice and OptionalSlice allow you to access specific parts of your application’s state." }

    @Slice(\.user, \.name) var name: String

    var body: some View {
        VStack {
            Text("Username: \(name)")
            Button("Update Username") {
                name = "NewUsername"
            }
        }
    }
}
