//
//  AppState.swift
//  Wager
//
//  Created by Abosh Upadhyaya on 1/31/26.
//

import Combine
import Foundation

@MainActor
class AppState: ObservableObject {
    @Published var user = User(balanceCents: 1000)  // $10 fake balance
    @Published var wagers: [Wager] = []

    func createWager(title: String, amountCents: Int, dueAt: Date, charity: CharityCategory) {
        let wager = Wager(id: UUID(), title: title, amountCents: amountCents, dueAt: dueAt, charity: charity, status: .active)
        user.balanceCents -= amountCents
        wagers.append(wager)
    }

    func resolveWager(_ wager: Wager, didComplete: Bool) {
        guard let index = wagers.firstIndex(where: { $0.id == wager.id }) else { return }

        if didComplete {
            wagers[index].status = .completed
            user.balanceCents += wager.amountCents
        } else {
            wagers[index].status = .failed
            // money is gone -> charity
        }
    }
}
