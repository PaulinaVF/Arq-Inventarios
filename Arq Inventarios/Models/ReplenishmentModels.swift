//
//  ReplenishmentModels.swift
//  Arq Inventarios
//
//  Created by Paulina Vara on 24/11/25.
//

import Foundation

struct StockItem: Identifiable {
    let id: String
    let name: String
    var currentQuantity: Int
}

struct ReplenishmentSuggestion: Identifiable {
    let id = UUID()
    let productName: String
    let currentQuantity: Int
    let suggestedQuantity: Int
}

struct PurchaseOrder {
    let id = UUID()
    let lines: [ReplenishmentSuggestion]
}
