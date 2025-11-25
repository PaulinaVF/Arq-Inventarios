//
//  ReplenishmentView.swift
//  Arq Inventarios
//
//  Created by Paulina Vara on 24/11/25.
//

import SwiftUI

struct ReplenishmentView: View {
    @StateObject private var viewModel = ReplenishmentViewModel()
    
    var body: some View {
        VStack {
            if viewModel.suggestions.isEmpty {
                Text("Cargando sugerencias...")
                    .onAppear {
                        viewModel.loadSuggestions()
                    }
            } else {
                Form {
                    Section(header: Text("Sugerencias de reabasto")) {
                        ForEach(viewModel.suggestions) { suggestion in
                            Button {
                                viewModel.toggleSelection(for: suggestion)
                            } label: {
                                HStack {
                                    VStack(alignment: .leading) {
                                        Text(suggestion.productName)
                                            .font(.headline)
                                        Text("Existencia actual: \(suggestion.currentQuantity)")
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                        Text("Sugerencia: pedir \(suggestion.suggestedQuantity)")
                                            .font(.caption2)
                                    }
                                    Spacer()
                                    if viewModel.isSelected(suggestion) {
                                        Image(systemName: "checkmark.circle.fill")
                                            .foregroundColor(.green)
                                    } else {
                                        Image(systemName: "circle")
                                            .foregroundColor(.secondary)
                                    }
                                }
                            }
                        }
                    }
                    
                    Section {
                        Button("Recargar sugerencias") {
                            viewModel.loadSuggestions()
                        }
                        .buttonStyle(.bordered)
                        
                        Button("Generar órdenes") {
                            viewModel.generateOrders()
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    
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
        .navigationTitle("Reabasto")
    }
}
