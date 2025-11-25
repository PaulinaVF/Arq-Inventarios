//
//  ReplenishmentService.swift
//  Arq Inventarios
//
//  Created by Paulina Vara on 24/11/25.
//

import Foundation

class InventoryStockService {
    func loadCurrentStock() -> [StockItem] {
        [
            StockItem(id: "P1", name: "Producto 1", currentQuantity: 2),
            StockItem(id: "P2", name: "Producto 2", currentQuantity: 10),
            StockItem(id: "P3", name: "Producto 3", currentQuantity: 1),
            StockItem(id: "P4", name: "Producto 4", currentQuantity: 7)
        ]
    }
}

class ReplenishmentService {
    let minStock = 5
    
    func generateSuggestions(from stock: [StockItem]) -> [ReplenishmentSuggestion] {
        stock.compactMap { item in
            if item.currentQuantity < minStock {
                let needed = minStock - item.currentQuantity
                return ReplenishmentSuggestion(
                    productName: item.name,
                    currentQuantity: item.currentQuantity,
                    suggestedQuantity: needed
                )
            } else {
                return nil
            }
        }
    }
}

class OrderService {
    func createOrder(from suggestions: [ReplenishmentSuggestion]) -> PurchaseOrder {
        PurchaseOrder(lines: suggestions)
    }
    
    func notifyFinance(order: PurchaseOrder) {
        print("Notificando a Finanzas la orden \(order.id)")
        for line in order.lines {
            print(" - \(line.productName): pedir \(line.suggestedQuantity) (stock actual: \(line.currentQuantity))")
        }
        print("Finanzas recibe la notificación de órdenes para aprobación.")
    }
}
