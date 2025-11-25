//
//  InventoryEntryService.swift
//  Arq Inventarios
//
//  Created by Paulina Vara on 24/11/25.
//

import Foundation

enum EntryError: Error {
    case missingSelection
    case invalidQuantity
}

class InventoryEntryRepository {
    static let shared = InventoryEntryRepository()
    
    let products: [EntryProduct] = [
        EntryProduct(id: "P1", name: "Producto 1"),
        EntryProduct(id: "P2", name: "Producto 2"),
        EntryProduct(id: "P3", name: "Producto 3")
    ]
    
    let warehouses: [EntryWarehouse] = [
        EntryWarehouse(id: "W1", name: "Almacén 1"),
        EntryWarehouse(id: "W2", name: "Almacén 2")
    ]
    
    // [idAlmacén : [idProducto : cantidad]]
    private(set) var stock: [String: [String: Int]] = [
        "W1": ["P1": 100, "P2": 50, "P3": 20],
        "W2": ["P1": 10,  "P2": 5,  "P3": 30]
    ]
    
    func addEntry(productID: String, warehouseID: String, quantity: Int) {
        var warehouseStock = stock[warehouseID] ?? [:]
        let current = warehouseStock[productID] ?? 0
        warehouseStock[productID] = current + quantity
        stock[warehouseID] = warehouseStock
    }
    
    func currentStockRows() -> [StockRow] {
        var rows: [StockRow] = []
        
        for warehouse in warehouses {
            let warehouseStock = stock[warehouse.id] ?? [:]
            
            for product in products {
                let qty = warehouseStock[product.id] ?? 0
                let row = StockRow(
                    warehouseName: warehouse.name,
                    productName: product.name,
                    quantity: qty
                )
                rows.append(row)
            }
        }
        return rows
    }
}

class InventoryEntryService {
    
    private let repository = InventoryEntryRepository.shared
    
    func loadCatalogAndStock() -> ([EntryProduct], [EntryWarehouse], [StockRow]) {
        let products = repository.products
        let warehouses = repository.warehouses
        let stock = repository.currentStockRows()
        return (products, warehouses, stock)
    }
    
    func registerEntry(product: EntryProduct?,
                       warehouse: EntryWarehouse?,
                       quantityText: String) throws {
        
        guard let product = product,
              let warehouse = warehouse else {
            throw EntryError.missingSelection
        }
        
        guard let qty = Int(quantityText), qty > 0 else {
            throw EntryError.invalidQuantity
        }
        
        repository.addEntry(productID: product.id,
                            warehouseID: warehouse.id,
                            quantity: qty)
    }
    
    func loadStockRows() -> [StockRow] {
        repository.currentStockRows()
    }
}
