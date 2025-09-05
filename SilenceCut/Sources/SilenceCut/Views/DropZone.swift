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
            .onDrop(of: [.fileURL], isTargeted: $isTargeted) { providers in
                handleDrop(providers: providers)
            }
            .onTapGesture {
                showFilePicker()
            }
            .animation(.easeInOut(duration: 0.2), value: isTargeted)
    }
    
    private func handleDrop(providers: [NSItemProvider]) -> Bool {
        print("DEBUG: handleDrop() called with \(providers.count) providers")
        
        for (index, provider) in providers.enumerated() {
            print("DEBUG: Provider \(index) has registered type identifiers: \(provider.registeredTypeIdentifiers)")
            
            // Check what types this provider can handle
            for typeId in provider.registeredTypeIdentifiers {
                print("DEBUG: Checking type: \(typeId)")
                
                if typeId == "public.file-url" {
                    print("DEBUG: Found public.file-url, loading...")
                    
                    provider.loadItem(forTypeIdentifier: typeId, options: nil) { (urlItem, error) in
                        DispatchQueue.main.async {
                            if let error = error {
                                print("DEBUG: Error loading file URL: \(error)")
                                self.appState.showError("Failed to load dropped file: \(error.localizedDescription)")
                                return
                            }
                            
                            if let url = urlItem as? URL {
                                print("DEBUG: Successfully loaded URL: \(url.path)")
                                self.validateAndSelectFile(url)
                                return
                            }
                            
                            if let data = urlItem as? Data {
                                print("DEBUG: Got data, trying to convert to URL")
                                if let urlString = String(data: data, encoding: .utf8),
                                   urlString.hasPrefix("file://"),
                                   let url = URL(string: urlString) {
                                    print("DEBUG: Successfully converted data to URL: \(url.path)")
                                    self.validateAndSelectFile(url)
                                    return
                                }
                            }
                            
                            print("DEBUG: Could not convert item to URL, item type: \(type(of: urlItem))")
                            if let urlItem = urlItem {
                                print("DEBUG: Item description: \(urlItem)")
                            }
                            self.appState.showError("Failed to load dropped file")
                        }
                    }
                    return true
                }
            }
        }
        
        // Fallback: try the old method
        print("DEBUG: No public.file-url found, trying fallback method")
        guard let provider = providers.first else { 
            print("DEBUG: No providers found")
            return false 
        }
        
        if provider.canLoadObject(ofClass: URL.self) {
            print("DEBUG: Provider can load URL object (fallback)")
            _ = provider.loadObject(ofClass: URL.self) { url, error in
                DispatchQueue.main.async {
                    if let error = error {
                        print("DEBUG: Fallback error: \(error)")
                        self.appState.showError("Failed to load dropped file: \(error.localizedDescription)")
                    } else if let url = url {
                        print("DEBUG: Fallback success: \(url.path)")
                        self.validateAndSelectFile(url)
                    } else {
                        print("DEBUG: Fallback URL was nil")
                        self.appState.showError("Failed to load dropped file")
                    }
                }
            }
            return true
        }
        
        print("DEBUG: No viable way to load file from providers")
        DispatchQueue.main.async {
            self.appState.showError("Unsupported file type")
        }
        return false
    }
    
    private func showFilePicker() {
        print("DEBUG: showFilePicker() called - opening file picker directly")
        
        // File picker is now working, open it directly
        self.attemptStandardFilePicker()
    }
    
    private func attemptStandardFilePicker() {
        print("DEBUG: Opening standard file picker")
        
        DispatchQueue.main.async {
            let panel = NSOpenPanel()
            panel.allowsMultipleSelection = false
            panel.canChooseDirectories = false  
            panel.canChooseFiles = true
            
            // Use modern allowedContentTypes
            let supportedContentTypes: [UTType] = [
                .mpeg4Movie, .quickTimeMovie, .avi, .mp3, .wav, .aiff, .movie, .audio,
                UTType(filenameExtension: "mkv") ?? .movie,
                UTType(filenameExtension: "webm") ?? .movie,
                UTType(filenameExtension: "m4a") ?? .audio,
                UTType(filenameExtension: "aac") ?? .audio,
                UTType(filenameExtension: "flac") ?? .audio
            ]
            
            panel.allowedContentTypes = supportedContentTypes
            panel.allowsOtherFileTypes = true
            panel.prompt = "Open"
            panel.title = "Select Media File"
            
            print("DEBUG: About to call runModal...")
            let response = panel.runModal()
            print("DEBUG: runModal returned: \(response.rawValue)")
            
            switch response {
            case .OK:
                if let url = panel.url {
                    print("DEBUG: File picker worked! Selected: \(url.path)")
                    self.validateAndSelectFile(url)
                    return
                } else {
                    print("DEBUG: OK response but no URL")
                    self.showFilePickerFailedAlert()
                    return
                }
            case .cancel:
                print("DEBUG: User cancelled file picker")
                return
            default:
                print("DEBUG: File picker failed with response: \(response.rawValue)")
                self.showFilePickerFailedAlert()
                return
            }
        }
    }
    
    private func showFilePickerFailedAlert() {
        DispatchQueue.main.async {
            let alert = NSAlert()
            alert.messageText = "File Picker Unavailable"
            alert.informativeText = """
            The system file picker is not available. This is a known macOS issue with some app configurations.
            
            Please use drag & drop instead:
            1. Open Finder and locate your video or audio file
            2. Drag the file directly onto this window
            3. The file will be processed automatically
            
            Drag & drop is reliable and works with all supported formats.
            """
            alert.addButton(withTitle: "OK")
            alert.alertStyle = .warning
            alert.runModal()
        }
    }
    
    private func showSimpleAlert() {
        print("DEBUG: Showing fallback alert")
        DispatchQueue.main.async {
            let alert = NSAlert()
            alert.messageText = "File Selection Issue"
            alert.informativeText = "The file picker couldn't open. This may be due to app permissions. Try dragging and dropping a file instead, or check System Preferences > Security & Privacy."
            alert.addButton(withTitle: "OK")
            alert.runModal()
        }
    }
    
    private func validateAndSelectFile(_ url: URL) {
        print("DEBUG: validateAndSelectFile() called with: \(url.path)")
        // Basic validation
        guard url.startAccessingSecurityScopedResource() else {
            print("DEBUG: Failed to start accessing security scoped resource")
            appState.showError("Cannot access the selected file")
            return
        }
        
        defer { url.stopAccessingSecurityScopedResource() }
        
        // Check if file exists and is readable
        guard FileManager.default.isReadableFile(atPath: url.path) else {
            print("DEBUG: File is not readable at path: \(url.path)")
            appState.showError("The selected file is not readable")
            return
        }
        
        // Validate file format
        let fileExtension = url.pathExtension.lowercased()
        let supportedExtensions = ["mp4", "mov", "mkv", "avi", "webm", "wav", "mp3", "m4a", "aac", "flac"]
        
        guard supportedExtensions.contains(fileExtension) else {
            print("DEBUG: Unsupported file extension: .\(fileExtension)")
            appState.showError("Unsupported file format: .\(fileExtension)")
            return
        }
        
        // File is valid, select it
        print("DEBUG: File validation successful, selecting file")
        appState.selectFile(url)
    }
}