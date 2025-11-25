//
//  SyncModels.swift
//  Arq Inventarios
//
//  Created by Paulina Vara on 24/11/25.
//

import Foundation

struct SyncItem: Identifiable {
    let id = UUID()
    let productName: String
    var localQuantity: Int
    var externalQuantity: Int
}
