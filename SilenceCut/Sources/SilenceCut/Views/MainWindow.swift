import SwiftUI

struct MainWindow: View {
    @EnvironmentObject var appState: AppState
    @StateObject private var processingManager = ProcessingManager()
    
    var body: some View {
        VStack(spacing: 20) {
            // Title Bar Area (handled by system)
            
            if appState.isFileSelected {
                // Processing View
                ProcessingView()
            } else {
                // Initial View with Drag & Drop
                initialView
            }
        }
        .padding(20)
        .frame(minWidth: 600, minHeight: 500)
        .alert("Error", isPresented: $appState.showError) {
            Button("OK") {
                appState.clearError()
            }
        } message: {
            Text(appState.errorMessage)
        }
        .alert("Success", isPresented: $appState.showSuccess) {
            Button("OK") {
                appState.clearSuccess()
            }
        } message: {
            Text(appState.successMessage)
        }
    }
    
    private var initialView: some View {
        VStack(spacing: 20) {
            // File Drop Zone
            DropZone()
                .frame(height: 150)
            
            // Audio Detection Settings Panel
            audioDetectionSettings
            
            // Export Format Selection
            exportFormatSection
            
            // Action Buttons
            actionButtons
        }
    }
    
    private var audioDetectionSettings: some View {
        GroupBox {
            VStack(alignment: .leading, spacing: 15) {
                Text("Audio Detection Settings")
                    .font(.headline)
                
                // Threshold Slider
                VStack(alignment: .leading, spacing: 5) {
                    HStack {
                        Text("Threshold:")
                        Spacer()
                        Text("\(Int(appState.threshold)) dB")
                            .foregroundColor(.secondary)
                            .monospaced()
                    }
                    
                    Slider(value: $appState.threshold, in: -80...(-10), step: 1) {
                        Text("Threshold")
                    } minimumValueLabel: {
                        Text("-80dB")
                            .font(.caption)
                    } maximumValueLabel: {
                        Text("-10dB")
                            .font(.caption)
                    }
                }
                
                // Margin Slider
                VStack(alignment: .leading, spacing: 5) {
                    HStack {
                        Text("Margin:")
                        Spacer()
                        Text("\(Int(appState.margin * 1000)) ms")
                            .foregroundColor(.secondary)
                            .monospaced()
                    }
                    
                    Slider(value: $appState.margin, in: 0...5.0, step: 0.1) {
                        Text("Margin")
                    } minimumValueLabel: {
                        Text("0ms")
                            .font(.caption)
                    } maximumValueLabel: {
                        Text("5000ms")
                            .font(.caption)
                    }
                }
                
                // Preview Option
                Toggle("Preview changes before export", isOn: $appState.previewEnabled)
            }
            .padding()
        }
    }
    
    private var exportFormatSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Export Format:")
                .font(.headline)
            
            Picker("Export Format", selection: $appState.selectedExportFormat) {
                ForEach(ExportFormat.allCases) { format in
                    Text(format.displayName).tag(format)
                }
            }
            .pickerStyle(MenuPickerStyle())
            
            // Output Directory Selection
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Output Directory:")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    if let outputDir = appState.outputDirectory {
                        Text(outputDir.path)
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .lineLimit(1)
                            .truncationMode(.middle)
                    } else {
                        Text("Desktop (default)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                Spacer()
                
                Button("Choose...") {
                    appState.selectOutputDirectory()
                }
                .buttonStyle(.bordered)
            }
        }
    }
    
    private var actionButtons: some View {
        HStack(spacing: 15) {
            // Advanced Settings Button
            Button(action: {
                appState.showAdvancedSettings.toggle()
            }) {
                HStack {
                    Image(systemName: "gear")
                    Text("Advanced Settings")
                }
            }
            .sheet(isPresented: $appState.showAdvancedSettings) {
                AdvancedSettingsView()
                    .environmentObject(appState)
            }
            
            Spacer()
            
            // Preview Button  
            Button("Preview") {
                // TODO: Implement preview functionality
            }
            .disabled(!appState.isFileSelected)
            
            // Export Timeline Button
            Button("Export Timeline") {
                processingManager.startProcessing(appState: appState)
            }
            .disabled(!appState.isFileSelected || appState.isProcessing)
            .buttonStyle(.borderedProminent)
        }
    }
}