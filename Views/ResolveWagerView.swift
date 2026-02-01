//
//  ResolveWagerView.swift
//  Wager
//
//  Created by Abosh Upadhyaya on 1/31/26.
//

import SwiftUI

struct ResolveWagerView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    
    let wager: Wager
    
    var body: some View {
        VStack(spacing: 24) {
            Text(wager.title).font(.title2).multilineTextAlignment(.center)
            
            Text("Did you do it?").font(.headline)
            
            Button("Yes, I did it") {
                appState.resolveWager(wager, didComplete: true)
                dismiss()
            }.buttonStyle(.borderedProminent)
            
            Button("No, I didn't") {
                appState.resolveWager(wager, didComplete: false)
                dismiss()
            }.buttonStyle(.bordered)
        }
        .padding()
        .navigationTitle("Resolve")
    }
}
