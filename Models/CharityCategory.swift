//
//  CharityCategory.swift
//  Wager
//
//  Created by Abosh Upadhyaya on 1/31/26.
//

enum CharityCategory: String, CaseIterable, Identifiable {
    case oceans
    case forests
    case children
    case animals
    case education
    case health
    
    var id: String { rawValue }
}
