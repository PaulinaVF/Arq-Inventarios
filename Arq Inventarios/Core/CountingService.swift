//
//  CountingService.swift
//  Arq Inventarios
//
//  Created by Paulina Vara on 24/11/25.
//

import Foundation

class CountingService {
    
    // Para ejemplos de prueba usare estos valores en lugar de conexión con la nube
    let testProductsQuantity = [100, 200, 300]
    
    // Productos locales (simula "base de datos" o backend)
    private(set) var localProducts: [Product] = []
    
    func loadSampleProducts() -> [Product] {
        let products = [
            Product(id: "P1", name: "Producto 1", systemQuantity: testProductsQuantity[0]),
            Product(id: "P2", name: "Producto 2", systemQuantity: testProductsQuantity[1]),
            Product(id: "P3", name: "Producto 3", systemQuantity: testProductsQuantity[2])
        ]
        
        localProducts = products
        return products
    }
    
    func reconcile(countInputs: [CountInput]) -> [Difference] {
        var result: [Difference] = []
        
        for input in countInputs {
            guard let counted = Int(input.countedQuantity) else { continue }
            let system = input.product.systemQuantity
            
            if counted != system {
                let diff = Difference(
                    productName: input.product.name,
                    systemQuantity: system,
                    countedQuantity: counted,
                    difference: counted - system
                )
                result.append(diff)
            }
        }
        
        return result
    }
    
    func applyAdjustments(_ differences: [Difference]) {
        print("Aplicando ajustes localmente...")
        
        for diff in differences {
            print(" - \(diff.productName): \(diff.systemQuantity) → \(diff.countedQuantity)")
            
            if let index = localProducts.firstIndex(where: { $0.name == diff.productName }) {
                localProducts[index].systemQuantity = diff.countedQuantity
            }
        }
        
        print("Ajustes aplicados localmente.")
    }
}

