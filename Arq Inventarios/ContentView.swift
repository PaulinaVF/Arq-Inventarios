//
//  ContentView.swift
//  Arq Inventarios
//
//  Created by Paulina Vara on 24/11/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                
                NavigationLink("1. Conteo y conciliación") {
                    CountingView()
                }
                .buttonStyle(.borderedProminent)
                
                NavigationLink("2. Reabasto") {
                    ReplenishmentView()
                }
                .buttonStyle(.borderedProminent)
                
                NavigationLink("3. Registro de entrada") {
                    EntryView()
                }
                .buttonStyle(.borderedProminent)
                
                NavigationLink("4. Sincronización externa") {
                    IntegrationView()
                }
                .buttonStyle(.borderedProminent)
                
                Spacer()
            }
            .padding()
            .navigationTitle("Sistema de inventario")
        }
    }
}


#Preview {
    ContentView()
}
