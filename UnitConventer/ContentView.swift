//
//  ContentView.swift
//  UnitConventer
//
//  Created by Ihor Sukhachov on 31.10.2025.
//

import SwiftUI

struct ContentView: View {
    @State private var temperature: Double = 0.0
    @State private var inputUnit: String = "Celsium"
    @State private var outPutUnit: String = "Celsium"
    
    let temperatureUnits = ["Celsium", "Kelvin", "Fahrengeit"]
    var inputTemperatere: Double {
        if inputUnit == "Celsium" {
            return temperature
        }
        else if inputUnit == "Kelvin" {
            return temperature + 273.15
        }
        else {
            return (temperature * 9/5) + 32
        }
    }
    var outputTemperatere: Double {
        if outPutUnit == "Celsium" {
            return inputTemperatere
        }
        else if outPutUnit == "Kelvin" {
            return inputTemperatere - 273.15
        }
        else {
            return (inputTemperatere - 32) * 5/9
        }
          }
    var body: some View {
        NavigationStack{
            Form {
                Section("Enter the temperature:") {
                    TextField("Temperature", value: $temperature, format:.number).keyboardType(.decimalPad)
                }
                Section("Convert from") {
                    Picker("Convert from", selection: $inputUnit){
                        ForEach(temperatureUnits, id: \.self) {
                            Text("\($0)")
                            
                        }
                        
                    }.pickerStyle(.segmented)
                }
                Section("Convert to") {
                    Picker("Convert to", selection: $outPutUnit){
                        ForEach(temperatureUnits, id: \.self) {
                            Text("\($0)")
                            
                        }
                        
                    }.pickerStyle(.segmented)
                }
                Section("Output") {
                    Text("\(outputTemperatere, specifier: "%.2f") \(outPutUnit)")
                }
                
            }.navigationTitle("Temperature Conventer")
        }
        
        
    }
}
#Preview {
    ContentView()
}
