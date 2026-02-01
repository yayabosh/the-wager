//
//  HomeView.swift
//  Wager
//
//  Created by Abosh Upadhyaya on 1/31/26.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var appState: AppState
    
    var activeWagers: [Wager] {
        appState.wagers.filter { $0.status == .active }
    }
    
    var body: some View {
        VStack(spacing: 24) {
            Text(#"Balance: $\#(Double(appState.user.balanceCents) / 100, specifier: "%.2f")"#)
            
            if activeWagers.isEmpty {
                Text("No active wagers").foregroundStyle(.secondary)
            } else {
                List(activeWagers) { wager in
                    NavigationLink {
                        ResolveWagerView(wager: wager)
                    } label: {
                        VStack(alignment: .leading) {
                            Text(wager.title)
                            Text("Due today").font(.caption).foregroundStyle(.secondary)
                        }
                    }
                }
            }
            
            NavigationLink("Create Wager") {
                CreateWagerView()
            }
            .buttonStyle(.borderedProminent)
            
            Spacer()
        }
        .padding()
        .navigationTitle("The Wager")
    }
}
