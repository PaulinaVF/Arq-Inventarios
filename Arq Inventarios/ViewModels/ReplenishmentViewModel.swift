//
//  ReplenishmentViewModel.swift
//  Arq Inventarios
//
//  Created by Paulina Vara on 24/11/25.
//

import Foundation

class ReplenishmentViewModel: ObservableObject {
    @Published var suggestions: [ReplenishmentSuggestion] = []
    @Published var selectedSuggestionIDs: Set<UUID> = []
    @Published var statusMessage: String?
    
    private let stockService = InventoryStockService()
    private let replService = ReplenishmentService()
    private let orderService = OrderService()
    
    func loadSuggestions() {
        let stock = stockService.loadCurrentStock()
        let generated = replService.generateSuggestions(from: stock)
        suggestions = generated
        selectedSuggestionIDs = []
        
        if generated.isEmpty {
            statusMessage = "No hay productos con necesidad de reabasto."
        } else {
            statusMessage = "Selecciona los productos para generar órdenes."
        }
    }
    
    func toggleSelection(for suggestion: ReplenishmentSuggestion) {
        if selectedSuggestionIDs.contains(suggestion.id) {
            selectedSuggestionIDs.remove(suggestion.id)
        } else {
            selectedSuggestionIDs.insert(suggestion.id)
        }
    }
    
    func isSelected(_ suggestion: ReplenishmentSuggestion) -> Bool {
        selectedSuggestionIDs.contains(suggestion.id)
    }
    
    func generateOrders() {
        let selected = suggestions.filter { isSelected($0) }
        
        guard !selected.isEmpty else {
            statusMessage = "Selecciona al menos un producto para generar órdenes."
            return
        }
        
        let order = orderService.createOrder(from: selected)
        orderService.notifyFinance(order: order)
        
        statusMessage = "Órdenes generadas y notificadas a Finanzas."
    }
}
