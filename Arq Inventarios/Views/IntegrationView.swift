//
//  IntegrationView.swift
//  Arq Inventarios
//
//  Created by Paulina Vara on 24/11/25.
//

import SwiftUI

struct IntegrationView: View {
    @StateObject private var viewModel = IntegrationViewModel()
    
    var body: some View {
        Form {
            Section {
                Button {
                    viewModel.syncNow()
                } label: {
                    if viewModel.isSyncing {
                        HStack {
                            ProgressView()
                            Text("Sincronizando...")
                        }
                    } else {
                        Text("Sincronizar ahora")
                    }
                }
                .disabled(viewModel.isSyncing)
            }
            
            if let message = viewModel.statusMessage {
                Section {
                    Text(message)
                        .font(.footnote)
                        .foregroundColor(.secondary)
                }
            }
            
            Section(header: Text("Inventario local vs externo")) {
                ForEach(viewModel.items) { item in
                    VStack(alignment: .leading) {
                        Text(item.productName)
                            .font(.headline)
                        HStack {
                            Text("Local: \(item.localQuantity)")
                            Spacer()
                            Text("Externo: \(item.externalQuantity)")
                        }
                        .font(.caption)
                    }
                }
            }
        }
        .navigationTitle("Sincronización")
        .onAppear {
            viewModel.loadData()
        }
    }
}
