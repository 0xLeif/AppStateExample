import AppState
import SwiftUI

struct ConstantExample: Example {
    var title: String { "Constant" }
    var description: String { "Constant provides immutable, read-only access to values within your application’s state, ensuring safety when accessing values that should not be modified." }

    @Constant(\.user, \.name) var name: String

    var body: some View {
        Text("Username: \(name)")
    }
}
