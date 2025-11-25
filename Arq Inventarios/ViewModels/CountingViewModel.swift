//
//  CountingViewModel.swift
//  Arq Inventarios
//
//  Created by Paulina Vara on 24/11/25.
//

import Foundation

class CountingViewModel: ObservableObject {
    @Published var countInputs: [CountInput] = []
    @Published var differences: [Difference] = []
    @Published var statusMessage: String?
    
    private let service = CountingService()
    
    func startNewCounting() {
        let products = service.loadSampleProducts()
        countInputs = products.map { product in
            CountInput(product: product, countedQuantity: "")
        }
        differences = []
        statusMessage = nil
    }
    
    func reconcile() {
        let diffs = service.reconcile(countInputs: countInputs)
        differences = diffs
        
        if diffs.isEmpty {
            statusMessage = "No se encontraron diferencias. El inventario es correcto."
        } else {
            statusMessage = "Se encontraron diferencias. Revisa los ajustes."
        }
    }
    
    func applyAdjustments() {
        guard !differences.isEmpty else {
            statusMessage = "No hay ajustes por aplicar."
            return
        }
        
        service.applyAdjustments(differences)
        
        let updatedProducts = service.localProducts
        
        countInputs = updatedProducts.map { product in
            CountInput(product: product, countedQuantity: "")
        }
        
        differences = []
        statusMessage = "Ajustes aplicados correctamente."
    }
}

