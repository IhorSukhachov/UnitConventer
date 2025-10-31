//
//  ContentView.swift
//  UnitConventer
//
//  Created by Ihor Sukhachov on 31.10.2025.
//

import SwiftUI

struct ContentView: View {
    @State private var temperature: Double = 0.0
    var body: some View {
        NavigationStack{
            Form {
                Section("Enter the temperature:") {
                    TextField("Temperature", value: $temperature, format:.number).keyboardType(.decimalPad)
                }
            }.navigationTitle("Temperature Conventer")
        }
    }
}




#Preview {
    ContentView()
}
