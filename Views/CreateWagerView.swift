//
//  CreateWagerView.swift
//  Wager
//
//  Created by Abosh Upadhyaya on 1/31/26.
//

import SwiftUI

struct CreateWagerView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    
    @State private var title = ""
    @State private var amountCents = 100
    @State private var selectedCharity: CharityCategory = .oceans
    
    var body: some View {
        Form {
            Section("What are you committing to?") {
                TextField("Go to the gym", text: $title)
            }

            Section("Amount") {
                Picker("Amount", selection: $amountCents) {
                    Text("$1").tag(100)
                    Text("$5").tag(500)
                    Text("$10").tag(1000)
                }
                .pickerStyle(.segmented)
            }
            
            Section("Charity") {
                Picker("Charity", selection: $selectedCharity) {
                    ForEach(CharityCategory.allCases) { category in
                        Text(category.rawValue.capitalized).tag(category)
                    }
                }
            }
            
            Button("Seal the pact") {
                appState.createWager(title: title, amountCents: amountCents, dueAt: Date(), charity: selectedCharity)
                dismiss()
            }
            .disabled(title.isEmpty)
        }
        .navigationTitle("New Wager")
    }
}
