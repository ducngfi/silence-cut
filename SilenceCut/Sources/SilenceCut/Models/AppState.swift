import SwiftUI
import Foundation

@MainActor
class AppState: ObservableObject {
    // File Management
    @Published var selectedFile: URL?
    @Published var isFileSelected: Bool = false
    
    // Processing State
    @Published var isProcessing: Bool = false
    @Published var processingProgress: Double = 0.0
    @Published var processingStatus: String = "Ready"
    
    // Audio Detection Settings
    @Published var threshold: Double = -30.0 // dB
    @Published var margin: Double = 0.2 // seconds
    @Published var silentSpeed: Double = 0.0
    @Published var videoSpeed: Double = 1.0
    
    // Export Settings
    @Published var selectedExportFormat: ExportFormat = .davinci
    @Published var exportWithVideo: Bool = false
    @Published var previewEnabled: Bool = false
    
    // Advanced Settings
    @Published var showAdvancedSettings: Bool = false
    @Published var editMethod: String = "auto"
    @Published var frameRate: Double = 30.0
    @Published var resolution: CGSize = CGSize(width: 1920, height: 1080)
    
    // Statistics
    @Published var originalDuration: Double = 0.0
    @Published var editedDuration: Double = 0.0
    @Published var removedDuration: Double = 0.0
    @Published var cutsCount: Int = 0
    
    // Error Handling
    @Published var showError: Bool = false
    @Published var errorMessage: String = ""
    
    // Current Preset
    @Published var selectedPreset: Preset?
    
    // Computed Properties
    var removalPercentage: Double {
        guard originalDuration > 0 else { return 0 }
        return (removedDuration / originalDuration) * 100
    }
    
    var timeSaved: String {
        let minutes = Int(removedDuration) / 60
        let seconds = Int(removedDuration) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    // Methods
    func selectFile(_ url: URL) {
        selectedFile = url
        isFileSelected = true
        resetStats()
    }
    
    func resetStats() {
        originalDuration = 0.0
        editedDuration = 0.0
        removedDuration = 0.0
        cutsCount = 0
    }
    
    func applyPreset(_ preset: Preset) {
        selectedPreset = preset
        threshold = preset.threshold
        margin = preset.margin
    }
    
    func showError(_ message: String) {
        errorMessage = message
        showError = true
    }
    
    func clearError() {
        showError = false
        errorMessage = ""
    }
}