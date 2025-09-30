//
//  SettingsView.swift
//  AIImagePlayground
//

import SwiftUI
import CoreML

struct SettingsView: View {
    @AppStorage("computeUnits") private var computeUnits = 0 // 0 = All
    @AppStorage("allowLowPrecision") private var allowLowPrecision = true
    @AppStorage("defaultSteps") private var defaultSteps = 20
    @AppStorage("defaultGuidanceScale") private var defaultGuidanceScale = 7.5
    
    var body: some View {
        TabView {
            Form {
                Section("Compute Units") {
                    Picker("Compute Units", selection: $computeUnits) {
                        Text("All (Recommended)").tag(0)
                        Text("CPU & Neural Engine").tag(1)
                        Text("CPU & GPU").tag(2)
                        Text("CPU Only").tag(3)
                    }
                    .pickerStyle(.radioGroup)
                    
                    Toggle("Allow Low Precision on GPU", isOn: $allowLowPrecision)
                        .help("Enables faster computation with minimal quality impact")
                }
                
                Section("Performance") {
                    Text("Apple Silicon Optimizations")
                        .font(.headline)
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Label("Metal Performance Shaders", systemImage: "checkmark.circle.fill")
                            .foregroundColor(.green)
                        Label("Neural Engine Acceleration", systemImage: "checkmark.circle.fill")
                            .foregroundColor(.green)
                        Label("Low Precision Accumulation", systemImage: "checkmark.circle.fill")
                            .foregroundColor(.green)
                    }
                    .font(.caption)
                }
            }
            .padding()
            .frame(width: 500, height: 400)
            .tabItem {
                Label("Performance", systemImage: "bolt.fill")
            }
            
            Form {
                Section("Generation Defaults") {
                    HStack {
                        Text("Steps")
                        Spacer()
                        TextField("Steps", value: $defaultSteps, format: .number)
                            .frame(width: 60)
                            .textFieldStyle(.roundedBorder)
                    }
                    
                    HStack {
                        Text("Guidance Scale")
                        Spacer()
                        TextField("Guidance Scale", value: $defaultGuidanceScale, format: .number)
                            .frame(width: 60)
                            .textFieldStyle(.roundedBorder)
                    }
                }
                
                Section("About") {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }
                    
                    HStack {
                        Text("Build")
                        Spacer()
                        Text("1")
                            .foregroundColor(.secondary)
                    }
                }
            }
            .padding()
            .frame(width: 500, height: 400)
            .tabItem {
                Label("General", systemImage: "gearshape")
            }
        }
    }
}
