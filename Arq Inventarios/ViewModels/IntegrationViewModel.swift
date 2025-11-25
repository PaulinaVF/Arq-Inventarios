//
//  IntegrationViewModel.swift
//  Arq Inventarios
//
//  Created by Paulina Vara on 24/11/25.
//

import Foundation

class IntegrationViewModel: ObservableObject {
    @Published var items: [SyncItem] = []
    @Published var statusMessage: String? = nil
    @Published var isSyncing: Bool = false
    
    private let service = IntegrationService()
    
    func loadData() {
        items = service.loadCurrentState()
        statusMessage = "Datos locales y externos sin sincronizar."
    }
    
    func syncNow() {
        isSyncing = true
        statusMessage = "Sincronizando con la plataforma externa..."
        
        service.syncManually { updatedItems in
            self.items = updatedItems
            self.isSyncing = false
            self.statusMessage = "Sincronización completada. Los datos están alineados."
        }
    }
}
