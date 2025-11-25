//
//  SyncIntegrationService.swift
//  Arq Inventarios
//
//  Created by Paulina Vara on 24/11/25.
//

import Foundation

class SyncInventoryRepository {
    static let shared = SyncInventoryRepository()
    
    private(set) var items: [SyncItem] = [
        SyncItem(productName: "Producto 1", localQuantity: 120, externalQuantity: 100),
        SyncItem(productName: "Producto 2", localQuantity: 60,  externalQuantity: 50),
        SyncItem(productName: "Producto 3", localQuantity: 25,  externalQuantity: 40)
    ]
    
    func getItems() -> [SyncItem] {
        items
    }
    
    func updateItems(_ newItems: [SyncItem]) {
        items = newItems
    }
}

class ExternalClientSimulator {
    func sync(items: [SyncItem], completion: @escaping ([SyncItem]) -> Void) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            let synced = items.map { item in
                SyncItem(
                    productName: item.productName,
                    localQuantity: item.localQuantity,
                    externalQuantity: item.localQuantity
                )
            }
            completion(synced)
        }
    }
}

class IntegrationService {
    private let repository = SyncInventoryRepository.shared
    private let client = ExternalClientSimulator()
    
    func loadCurrentState() -> [SyncItem] {
        repository.getItems()
    }
    
    func syncManually(completion: @escaping ([SyncItem]) -> Void) {
        let current = repository.getItems()
        client.sync(items: current) { synced in
            self.repository.updateItems(synced)
            completion(synced)
        }
    }
}
