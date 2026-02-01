//
//  Wager.swift
//  Wager
//
//  Created by Abosh Upadhyaya on 1/31/26.
//

import Foundation

struct Wager: Identifiable {
    let id: UUID
    let title: String
    let amountCents: Int
    let dueAt: Date
    let charity: CharityCategory
    var status: WagerStatus
}

enum WagerStatus {
    case active
    case completed
    case failed
}
