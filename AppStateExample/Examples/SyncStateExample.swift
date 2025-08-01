import AppState
import SwiftUI

struct SyncStateExample: Example {
    var title: String { "SyncState" }
    var description: String { "SyncState synchronizes app state across multiple devices using iCloud." }

    @SyncState(\.darkModeEnabled) var isDarkModeEnabled: Bool

    var body: some View {
        VStack {
            Toggle("Dark Mode", isOn: $isDarkModeEnabled)
        }
    }
}
