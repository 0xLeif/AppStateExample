import AppState
import SwiftUI

struct FileStateExample: Example {
    var title: String { "FileState" }
    var description: String { "FileState is used to store larger or more complex data persistently using the file system, making it ideal for caching or saving data that doesn't fit within the limitations of UserDefaults." }

    @FileState(\.largeDataset) var largeDataset: [String]

    var body: some View {
        List(largeDataset, id: \.self) { item in
            Text(item)
        }
        .onAppear {
            if largeDataset.isEmpty {
                largeDataset = ["First", "Second", "Third"]
            }
        }
    }
}
