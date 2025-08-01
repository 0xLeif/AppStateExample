import AppState
import SwiftUI

struct SyncStateExample: Example {
    var title: String { "SyncState" }
    var description: String {
        """
        `@SyncState` is a property wrapper that synchronizes a value across multiple devices using iCloud's key-value store.

        This is ideal for simple values that need to be kept in sync, like settings. The total amount of space available for your app is 1 MB, so it's not suitable for large amounts of data. For larger data, consider using `FileState` with an `iCloudFile` dependency.
        """
    }

    // Access the 'darkModeEnabled' value from the application's state.
    // This value is stored in iCloud and will be synchronized
    // across all devices logged into the same iCloud account.
    @SyncState(\.darkModeEnabled) var isDarkModeEnabled: Bool

    var body: some View {
        Form {
            Section("Sync Setting") {
                // This Toggle is bound to the 'isDarkModeEnabled' state.
                // Changing the value will update it in iCloud and on
                // other devices.
                Toggle("Dark Mode Enabled", isOn: $isDarkModeEnabled)
            }

            Section("Information") {
                Text("This value is synchronized with iCloud. To test, run this app on two devices with the same iCloud account and see the value change in real-time.")
            }

            Section("Requirements") {
                Text("For this feature to work, you must enable the 'iCloud' capability in your Xcode project and select 'Key-value storage'.")
            }
        }
    }
}
