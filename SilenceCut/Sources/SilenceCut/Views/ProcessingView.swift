import SwiftUI

struct ProcessingView: View {
    @EnvironmentObject var appState: AppState
    @StateObject private var processingManager = ProcessingManager()
    
    var body: some View {
        VStack(spacing: 20) {
            // File Information Header
            fileInfoHeader
            
            // Waveform Placeholder (Phase 2 feature)
            waveformSection
            
            // Settings and Statistics Section
            HStack(alignment: .top, spacing: 20) {
                // Detection Settings (Left Panel)
                detectionSettingsPanel
                
                // Statistics Panel (Right Panel)
                statisticsPanel
            }
            .frame(maxHeight: 200)
            
            // Export Options
            exportOptionsSection
            
            // Action Buttons
            actionButtonsSection
        }
    }
    
    private var fileInfoHeader: some View {
        HStack {
            Image(systemName: "doc.badge.gearshape")
                .font(.title2)
                .foregroundColor(.accentColor)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(appState.selectedFile?.lastPathComponent ?? "Unknown file")
                    .font(.headline)
                    .lineLimit(1)
                
                if let fileSize = getFileSize() {
                    Text(fileSize)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
            
            Button("Change File") {
                appState.isFileSelected = false
                appState.selectedFile = nil
                appState.resetStats()
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.small)
        }
        .padding()
        .background(Color(NSColor.controlBackgroundColor))
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
    
    private var waveformSection: some View {
        GroupBox {
            VStack {
                if appState.isProcessing {
                    // Processing state
                    VStack(spacing: 10) {
                        ProgressView(value: appState.processingProgress, total: 1.0)
                        Text(appState.processingStatus)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                } else if appState.originalDuration > 0 {
                    // Processed state - show simplified waveform
                    waveformVisualization
                } else {
                    // Initial state
                    Text("Waveform will appear here after processing")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .frame(height: 60)
                }
            }
            .frame(height: 80)
        } label: {
            Text("Waveform Visualization")
        }
    }
    
    private var waveformVisualization: some View {
        HStack(spacing: 1) {
            // Simplified waveform representation
            ForEach(0..<50, id: \.self) { index in
                Rectangle()
                    .fill(waveformColor(for: index))
                    .frame(height: CGFloat.random(in: 10...50))
            }
        }
        .frame(height: 60)
    }
    
    private func waveformColor(for index: Int) -> Color {
        // Simulate different sections: Keep (green), Remove (red), Margin (yellow)
        let random = Double(index) / 50.0
        if random < 0.3 {
            return .red.opacity(0.7)     // Silent sections to remove
        } else if random < 0.4 {
            return .yellow.opacity(0.7)  // Margin sections
        } else {
            return .green.opacity(0.7)   // Keep sections
        }
    }
    
    private var detectionSettingsPanel: some View {
        GroupBox("Detection") {
            VStack(alignment: .leading, spacing: 12) {
                // Threshold
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Text("Threshold:")
                        Spacer()
                        Text("\(Int(appState.threshold))dB")
                            .monospaced()
                            .foregroundColor(.secondary)
                    }
                    .font(.subheadline)
                    
                    Slider(value: $appState.threshold, in: -80...(-10), step: 1)
                        .controlSize(.small)
                }
                
                // Margin
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Text("Margin:")
                        Spacer()
                        Text("\(Int(appState.margin * 1000))ms")
                            .monospaced()
                            .foregroundColor(.secondary)
                    }
                    .font(.subheadline)
                    
                    Slider(value: $appState.margin, in: 0...5.0, step: 0.1)
                        .controlSize(.small)
                }
                
                // Speed Settings
                HStack {
                    VStack(alignment: .leading) {
                        Text("Silent Speed: \(appState.silentSpeed, specifier: "%.0f")x")
                        Text("Video Speed: \(appState.videoSpeed, specifier: "%.1f")x")
                    }
                    .font(.caption)
                    .foregroundColor(.secondary)
                }
            }
            .padding(.vertical, 8)
        }
    }
    
    private var statisticsPanel: some View {
        GroupBox("Statistics") {
            VStack(alignment: .leading, spacing: 8) {
                statisticRow("Original:", appState.originalDuration > 0 ? formatDuration(appState.originalDuration) : "--:--")
                statisticRow("After edit:", appState.editedDuration > 0 ? formatDuration(appState.editedDuration) : "--:--")
                statisticRow("Removed:", appState.removedDuration > 0 ? "\(appState.timeSaved) (\(Int(appState.removalPercentage))%)" : "--:-- (0%)")
                statisticRow("Cuts made:", appState.cutsCount > 0 ? "\(appState.cutsCount)" : "0")
            }
            .padding(.vertical, 8)
        }
    }
    
    private func statisticRow(_ label: String, _ value: String) -> some View {
        HStack {
            Text(label)
                .font(.subheadline)
            Spacer()
            Text(value)
                .font(.subheadline)
                .monospaced()
                .foregroundColor(.secondary)
        }
    }
    
    private var exportOptionsSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Export Options:")
                .font(.headline)
            
            HStack {
                Text("Format:")
                Picker("Export Format", selection: $appState.selectedExportFormat) {
                    ForEach(ExportFormat.allCases) { format in
                        Text(format.displayName).tag(format)
                    }
                }
                .pickerStyle(MenuPickerStyle())
                
                Spacer()
                
                Toggle("Also export rendered video file", isOn: $appState.exportWithVideo)
            }
            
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
    
    private var actionButtonsSection: some View {
        HStack(spacing: 15) {
            Button("Cancel") {
                appState.isFileSelected = false
                appState.selectedFile = nil
                appState.resetStats()
            }
            
            Button("Advanced") {
                appState.showAdvancedSettings.toggle()
            }
            .sheet(isPresented: $appState.showAdvancedSettings) {
                AdvancedSettingsView()
                    .environmentObject(appState)
            }
            
            Button("Preview in Player") {
                // TODO: Implement preview functionality
            }
            .disabled(appState.originalDuration == 0)
            
            Spacer()
            
            Button("Export") {
                processingManager.startProcessing(appState: appState)
            }
            .disabled(appState.isProcessing)
            .buttonStyle(.borderedProminent)
        }
    }
    
    // Helper Methods
    private func getFileSize() -> String? {
        guard let url = appState.selectedFile else { return nil }
        
        do {
            let attributes = try FileManager.default.attributesOfItem(atPath: url.path)
            if let size = attributes[.size] as? Int64 {
                return ByteCountFormatter.string(fromByteCount: size, countStyle: .file)
            }
        } catch {
            print("Error getting file size: \(error)")
        }
        
        return nil
    }
    
    private func formatDuration(_ duration: Double) -> String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}