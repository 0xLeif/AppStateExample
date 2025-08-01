//
//  AppStateExampleApp.swift
//  AppStateExample
//
//  Created by Leif on 11/1/23.
//

import AppState
import SwiftUI

@main
struct AppStateExampleApp: App {
    init() {
        Application
            .logging(isEnabled: true)
            .load(dependency: \.icloudStore)
            .load(dependency: \.keychain)
    }

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                Form {
                    Section("Examples") {
                        ExampleContainer(example: StateExample())
                        ExampleContainer(example: StoredStateExample())
                        ExampleContainer(example: SyncStateExample())
                        ExampleContainer(example: FileStateExample())
                        ExampleContainer(example: SecureStateExample())
                        ExampleContainer(example: ConstantExample())
                        ExampleContainer(example: SliceExample())
                    }
                    Section("Other") {
                        ExampleContainer(example: AppStateDependency())
                        ExampleContainer(example: ApplicationState())
                        ExampleContainer(example: AboutAppStateExample())
                    }
                    Section("Current Application State") {
                        CurrentApplicationState()
                    }
                }
                .navigationTitle("AppState")
            }
        }
    }
}
