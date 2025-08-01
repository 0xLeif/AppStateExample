import AppState
import SwiftUI

struct CurrentApplicationState: View {
    @Slice(\.user, \.name) private var username
    @SyncState(\.darkModeEnabled) private var darkModeEnabled

    var body: some View {
        Text("username: \(username)")
        Text("darkModeEnabled: \(darkModeEnabled)")
    }
}

#Preview {
    CurrentApplicationState()
}
