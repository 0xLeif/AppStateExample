import AppState
import SwiftUI

struct FileStateExample: Example {
    var title: String { "FileState" }
    var description: String {
        """
        `@FileState` is a property wrapper that stores a `Codable` value in a file in the app's document directory.

        This is perfect for storing larger amounts of data, like a dataset or a cached response from a network request. The data will persist between app launches.
        """
    }

    // Access the 'largeDataset' from the application's state.
    // This value is stored in a file in the app's documents directory.
    @FileState(\.largeDataset) var largeDataset: [String]

    private var fileURL: URL? {
        $largeDataset.url
    }

    var body: some View {
        Form {
            Section("File Content") {
                if largeDataset.isEmpty {
                    Text("No data in file.")
                } else {
                    List(largeDataset, id: \.self) { item in
                        Text(item)
                    }
                }
            }

            Section("Actions") {
                Button("Add Item") {
                    largeDataset.append("Item \(largeDataset.count + 1)")
                }
                Button("Clear Data") {
                    largeDataset.removeAll()
                }
            }

            Section("File Information") {
                if let url = fileURL {
                    Text("Data is stored at:\n\(url.path)")
                } else {
                    Text("Could not determine file location.")
                }
                Text("This data persists across app launches. Try adding some items, closing the app, and reopening it.")
            }
        }
    }
}
