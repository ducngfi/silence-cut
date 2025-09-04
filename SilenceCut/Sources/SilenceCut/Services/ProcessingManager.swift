import Foundation
import SwiftUI

@MainActor
class ProcessingManager: ObservableObject {
    private let autoEditorService = AutoEditorService()
    
    func startProcessing(appState: AppState) {
        guard let inputURL = appState.selectedFile else {
            appState.showError("No file selected")
            return
        }
        
        // Reset state and start processing
        appState.isProcessing = true
        appState.processingProgress = 0.0
        appState.processingStatus = "Preparing to process..."
        
        // Start processing in background task
        Task {
            do {
                // Update status on main actor
                await MainActor.run {
                    appState.processingStatus = "Starting auto-editor..."
                }
                
                let outputURL = try await autoEditorService.processFile(
                    inputURL: inputURL,
                    appState: appState,
                    progressHandler: { progress, status in
                        Task { @MainActor in
                            appState.processingProgress = progress
                            appState.processingStatus = status
                        }
                    }
                )
                
                // Success - update UI on main thread
                await MainActor.run {
                    appState.isProcessing = false
                    appState.processingStatus = "Processing completed successfully!"
                    self.handleProcessingSuccess(appState: appState, outputURL: outputURL)
                }
                
            } catch {
                // Error - update UI on main thread
                await MainActor.run {
                    appState.isProcessing = false
                    appState.processingStatus = "Processing failed"
                    appState.showError(error.localizedDescription)
                }
            }
        }
    }
    
    private func handleProcessingSuccess(appState: AppState, outputURL: URL? = nil) {
        appState.processingStatus = "Processing completed successfully!"
        
        // Update statistics (placeholder - in real implementation, parse from auto-editor output)
        appState.originalDuration = 634.0 // 10:34 
        appState.editedDuration = 492.0   // 08:12
        appState.removedDuration = 142.0  // 02:22
        appState.cutsCount = 47
        
        // Show success message with file location
        let message: String
        if let url = outputURL {
            message = "Timeline export completed successfully!\n\nFile saved to:\n\(url.path)"
        } else {
            message = "Timeline export completed successfully! The timeline file has been saved."
        }
        appState.showSuccess(message)
    }
    
    private func showExportDialog(outputURL: URL) {
        DispatchQueue.main.async {
            let savePanel = NSSavePanel()
            savePanel.allowedContentTypes = [.data] // Will be filtered by extension
            savePanel.nameFieldStringValue = outputURL.lastPathComponent
            savePanel.canCreateDirectories = true
            
            savePanel.begin { result in
                if result == .OK, let destinationURL = savePanel.url {
                    do {
                        // Move file from temp location to chosen location
                        if FileManager.default.fileExists(atPath: destinationURL.path) {
                            try FileManager.default.removeItem(at: destinationURL)
                        }
                        try FileManager.default.moveItem(at: outputURL, to: destinationURL)
                        
                        // Optionally open the file
                        NSWorkspace.shared.selectFile(destinationURL.path, inFileViewerRootedAtPath: destinationURL.deletingLastPathComponent().path)
                        
                    } catch {
                        // Handle error
                        print("Error saving file: \(error)")
                    }
                }
            }
        }
    }
    
    func cancelProcessing(appState: AppState) {
        autoEditorService.cancelCurrentOperation()
        appState.isProcessing = false
        appState.processingProgress = 0.0
        appState.processingStatus = "Cancelled"
    }
}