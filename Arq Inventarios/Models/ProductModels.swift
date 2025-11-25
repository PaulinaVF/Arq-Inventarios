//
//  ProductModels.swift
//  Arq Inventarios
//
//  Created by Paulina Vara on 24/11/25.
//

import Foundation

struct Product: Identifiable, Hashable {
    let id: String
    let name: String
    var systemQuantity: Int
}

struct CountInput: Identifiable {
    let id = UUID()
    let product: Product
    var countedQuantity: String   // texto para ligarlo a TextField
}

struct Difference: Identifiable {
    let id = UUID()
    let productName: String
    let systemQuantity: Int
    let countedQuantity: Int
    let difference: Int
}
