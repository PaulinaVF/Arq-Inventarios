//
//  InventoryEntryModels.swift
//  Arq Inventarios
//
//  Created by Paulina Vara on 24/11/25.
//

import Foundation

struct EntryProduct: Identifiable {
    let id: String
    let name: String
}

struct EntryWarehouse: Identifiable {
    let id: String
    let name: String
}

struct StockRow: Identifiable {
    let id = UUID()
    let warehouseName: String
    let productName: String
    let quantity: Int
}

