//
//  EntryView.swift
//  Arq Inventarios
//
//  Created by Paulina Vara on 24/11/25.
//

import SwiftUI

struct EntryView: View {
    @StateObject private var viewModel = EntryViewModel()
    
    var body: some View {
        Form {
            Section(header: Text("Datos de la entrada")) {
                if viewModel.products.isEmpty || viewModel.warehouses.isEmpty {
                    Text("Cargando catálogo...")
                        .onAppear {
                            viewModel.loadData()
                        }
                } else {
                    Picker("Producto", selection: $viewModel.selectedProductIndex) {
                        ForEach(viewModel.products.indices, id: \.self) { index in
                            Text(viewModel.products[index].name)
                                .tag(index)
                        }
                    }
                    
                    Picker("Almacén", selection: $viewModel.selectedWarehouseIndex) {
                        ForEach(viewModel.warehouses.indices, id: \.self) { index in
                            Text(viewModel.warehouses[index].name)
                                .tag(index)
                        }
                    }
                    
                    TextField("Cantidad", text: $viewModel.quantity)
                        .keyboardType(.numberPad)
                }
            }
            
            Section {
                Button("Registrar entrada") {
                    viewModel.registerEntry()
                }
                .buttonStyle(.borderedProminent)
            }
            
            if let message = viewModel.statusMessage {
                Section {
                    Text(message)
                        .foregroundColor(viewModel.isSuccess ? .green : .red)
                        .font(.footnote)
                }
            }
            
            Section(header: Text("Existencias por almacén")) {
                ForEach(viewModel.stockRows) { row in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(row.productName)
                                .font(.subheadline)
                            Text(row.warehouseName)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        Text("\(row.quantity)")
                    }
                }
            }
        }
        .navigationTitle("Registro de entrada")
    }
}

