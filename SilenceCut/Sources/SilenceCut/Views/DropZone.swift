import SwiftUI
import UniformTypeIdentifiers

struct DropZone: View {
    @EnvironmentObject var appState: AppState
    @State private var isTargeted = false
    
    private let supportedTypes: [UTType] = [
        .movie,           // Video files
        .mpeg4Movie,      // MP4
        .quickTimeMovie,  // MOV
        .audio,           // Audio files
        .mp3,             // MP3
        .wav,             // WAV
        .aiff,            // AIFF
        UTType(filenameExtension: "m4a") ?? .audio,  // M4A
        UTType(filenameExtension: "flac") ?? .audio, // FLAC
        UTType(filenameExtension: "mkv") ?? .movie,  // MKV
        UTType(filenameExtension: "avi") ?? .movie,  // AVI
        UTType(filenameExtension: "webm") ?? .movie, // WEBM
        UTType(filenameExtension: "aac") ?? .audio   // AAC
    ]
    
    var body: some View {
        RoundedRectangle(cornerRadius: 12)
            .fill(isTargeted ? Color.accentColor.opacity(0.2) : Color(NSColor.controlBackgroundColor))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(
                        isTargeted ? Color.accentColor : Color.secondary.opacity(0.3),
                        style: StrokeStyle(lineWidth: 2, dash: [10, 5])
                    )
            )
            .overlay(
                VStack(spacing: 15) {
                    Image(systemName: "folder.badge.plus")
                        .font(.system(size: 48))
                        .foregroundColor(isTargeted ? .accentColor : .secondary)
                    
                    VStack(spacing: 5) {
                        Text("Drag video or audio file here")
                            .font(.title2)
                            .fontWeight(.medium)
                        
                        Text("or click to browse")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    
                    Text("Supported formats: MP4, MOV, MKV, AVI, WEBM, WAV, MP3, M4A, AAC, FLAC")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
            )
            .onDrop(of: supportedTypes, isTargeted: $isTargeted) { providers in
                handleDrop(providers: providers)
            }
            .onTapGesture {
                showFilePicker()
            }
            .animation(.easeInOut(duration: 0.2), value: isTargeted)
    }
    
    private func handleDrop(providers: [NSItemProvider]) -> Bool {
        guard let provider = providers.first else { return false }
        
        _ = provider.loadObject(ofClass: URL.self) { url, error in
            DispatchQueue.main.async {
                if let url = url, error == nil {
                    validateAndSelectFile(url)
                } else {
                    appState.showError("Failed to load dropped file")
                }
            }
        }
        
        return true
    }
    
    private func showFilePicker() {
        let panel = NSOpenPanel()
        panel.allowsMultipleSelection = false
        panel.canChooseDirectories = false
        panel.canChooseFiles = true
        
        // Set allowed file types
        panel.allowedContentTypes = supportedTypes
        
        panel.begin { result in
            if result == .OK, let url = panel.url {
                validateAndSelectFile(url)
            }
        }
    }
    
    private func validateAndSelectFile(_ url: URL) {
        // Basic validation
        guard url.startAccessingSecurityScopedResource() else {
            appState.showError("Cannot access the selected file")
            return
        }
        
        defer { url.stopAccessingSecurityScopedResource() }
        
        // Check if file exists and is readable
        guard FileManager.default.isReadableFile(atPath: url.path) else {
            appState.showError("The selected file is not readable")
            return
        }
        
        // Validate file format
        let fileExtension = url.pathExtension.lowercased()
        let supportedExtensions = ["mp4", "mov", "mkv", "avi", "webm", "wav", "mp3", "m4a", "aac", "flac"]
        
        guard supportedExtensions.contains(fileExtension) else {
            appState.showError("Unsupported file format: .\(fileExtension)")
            return
        }
        
        // File is valid, select it
        appState.selectFile(url)
    }
}