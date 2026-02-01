//
//  WagerApp.swift
//  Wager
//
//  Created by Abosh Upadhyaya on 1/31/26.
//

import SwiftUI

@main
struct WagerApp: App {
    @StateObject var appState = AppState()

    var body: some Scene {
        WindowGroup {
            RootView().environmentObject(appState)
        }
    }
}
