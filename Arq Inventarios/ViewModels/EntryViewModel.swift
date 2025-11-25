//
//  MovementsViewModel.swift
//  Arq Inventarios
//
//  Created by Paulina Vara on 24/11/25.
//

import Foundation

import Foundation

// MovementsController
class EntryViewModel: ObservableObject {
    @Published var products: [EntryProduct] = []
    @Published var warehouses: [EntryWarehouse] = []
    @Published var selectedProductIndex: Int = 0
    @Published var selectedWarehouseIndex: Int = 0
    @Published var quantity: String = ""
    @Published var stockRows: [StockRow] = []
    @Published var statusMessage: String?
    @Published var isSuccess: Bool = false
    
    private let service = InventoryEntryService()
    
    func loadData() {
        let data = service.loadCatalogAndStock()
        products = data.0
        warehouses = data.1
        stockRows = data.2
        
        if selectedProductIndex >= products.count {
            selectedProductIndex = 0
        }
        if selectedWarehouseIndex >= warehouses.count {
            selectedWarehouseIndex = 0
        }
    }
    
    func registerEntry() {
        let product = products.isEmpty ? nil : products[selectedProductIndex]
        let warehouse = warehouses.isEmpty ? nil : warehouses[selectedWarehouseIndex]
        
        do {
            try service.registerEntry(product: product,
                                      warehouse: warehouse,
                                      quantityText: quantity)
            statusMessage = "Entrada registrada correctamente."
            isSuccess = true
            quantity = ""
            stockRows = service.loadStockRows()
        } catch EntryError.missingSelection {
            statusMessage = "Selecciona un producto y un almacén."
            isSuccess = false
        } catch EntryError.invalidQuantity {
            statusMessage = "La cantidad debe ser un número mayor a cero."
            isSuccess = false
        } catch {
            statusMessage = "Ocurrió un error al registrar la entrada."
            isSuccess = false
        }
    }
}

