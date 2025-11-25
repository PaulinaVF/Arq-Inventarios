//
//  CountingView.swift
//  Arq Inventarios
//
//  Created by Paulina Vara on 24/11/25.
//

import SwiftUI

struct CountingView: View {
    @StateObject private var viewModel = CountingViewModel()
    
    var body: some View {
        VStack {
            if viewModel.countInputs.isEmpty {
                Text("Cargando productos...")
                    .onAppear {
                        viewModel.startNewCounting()
                    }
            } else {
                Form {
                    // Sección de productos a contar
                    Section(header: Text("Productos a contar")) {
                        ForEach(viewModel.countInputs.indices, id: \.self) { index in
                            let input = viewModel.countInputs[index]
                            
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(input.product.name)
                                        .font(.headline)
                                    
                                    Text("Sistema: \(input.product.systemQuantity)")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                
                                Spacer()
                                
                                TextField("Conteo",
                                          text: Binding(
                                            get: { viewModel.countInputs[index].countedQuantity },
                                            set: { viewModel.countInputs[index].countedQuantity = $0 }
                                          ))
                                    .keyboardType(.numberPad)
                                    .frame(width: 70)
                                    .multilineTextAlignment(.trailing)
                            }
                        }
                    }
                    
                    // Botones principales
                    Section {
                        Button("Conciliar") {
                            viewModel.reconcile()
                        }
                        .buttonStyle(.borderedProminent)
                        
                        if !viewModel.differences.isEmpty {
                            Button("Aplicar ajustes") {
                                viewModel.applyAdjustments()
                            }
                            .buttonStyle(.bordered)
                        }
                    }
                    
                    // Diferencias encontradas
                    if !viewModel.differences.isEmpty {
                        Section(header: Text("Diferencias")) {
                            ForEach(viewModel.differences) { diff in
                                VStack(alignment: .leading) {
                                    Text(diff.productName)
                                        .font(.headline)
                                    
                                    Text("Sistema: \(diff.systemQuantity)  |  Conteo: \(diff.countedQuantity)")
                                        .font(.caption)
                                    
                                    Text("Diferencia: \(diff.difference)")
                                        .font(.caption2)
                                        .foregroundColor(.red)
                                }
                            }
                        }
                    }
                    
                    // Mensaje de estado
                    if let message = viewModel.statusMessage {
                        Section {
                            Text(message)
                                .font(.footnote)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
        }
        .navigationTitle("Conteo y conciliación")
    }
}
