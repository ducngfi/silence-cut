import SwiftUI

struct AdvancedSettingsView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) var dismiss
    @State private var selectedTab: AdvancedTab = .audio
    
    enum AdvancedTab: String, CaseIterable {
        case audio = "Audio"
        case speed = "Speed" 
        case timeline = "Timeline"
        case rendering = "Rendering"
        
        var systemImage: String {
            switch self {
            case .audio: return "waveform"
            case .speed: return "speedometer"
            case .timeline: return "timeline.selection"
            case .rendering: return "gearshape.2"
            }
        }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            header
            
            Divider()
            
            // Tab Navigation
            tabNavigation
            
            Divider()
            
            // Content Area
            ScrollView {
                tabContent
                    .padding(20)
            }
            
            Divider()
            
            // Footer Buttons
            footer
        }
        .frame(width: 500, height: 400)
    }
    
    private var header: some View {
        HStack {
            Text("Advanced Settings")
                .font(.title2)
                .fontWeight(.semibold)
            
            Spacer()
            
            Button("Done") {
                dismiss()
            }
            .keyboardShortcut(.return)
        }
        .padding()
    }
    
    private var tabNavigation: some View {
        HStack(spacing: 0) {
            ForEach(AdvancedTab.allCases, id: \.self) { tab in
                Button(action: {
                    selectedTab = tab
                }) {
                    HStack {
                        Image(systemName: tab.systemImage)
                        Text(tab.rawValue)
                    }
                    .foregroundColor(selectedTab == tab ? .white : .primary)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(
                        selectedTab == tab ? Color.accentColor : Color.clear,
                        in: RoundedRectangle(cornerRadius: 6)
                    )
                }
                .buttonStyle(PlainButtonStyle())
            }
            
            Spacer()
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
    }
    
    @ViewBuilder
    private var tabContent: some View {
        switch selectedTab {
        case .audio:
            audioTab
        case .speed:
            speedTab
        case .timeline:
            timelineTab
        case .rendering:
            renderingTab
        }
    }
    
    private var audioTab: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Edit Method
            VStack(alignment: .leading, spacing: 8) {
                Text("Edit Method:")
                    .font(.headline)
                
                Picker("Edit Method", selection: $appState.editMethod) {
                    Text("auto (default)").tag("auto")
                    Text("none").tag("none")
                    Text("all/e").tag("all/e")
                }
                .pickerStyle(MenuPickerStyle())
            }
            
            // Preset Selection
            VStack(alignment: .leading, spacing: 8) {
                Text("Presets:")
                    .font(.headline)
                
                LazyVGrid(columns: [
                    GridItem(.flexible()),
                    GridItem(.flexible())
                ], spacing: 10) {
                    ForEach(Preset.builtInPresets) { preset in
                        presetButton(preset)
                    }
                }
            }
            
            // Advanced Ranges (placeholder)
            VStack(alignment: .leading, spacing: 8) {
                Text("Advanced Ranges:")
                    .font(.headline)
                
                HStack {
                    Button("Cut-out: Add Range...") {
                        // TODO: Implement range selection
                    }
                    .disabled(true) // Phase 2 feature
                    
                    Button("Add-in: Add Range...") {
                        // TODO: Implement range selection  
                    }
                    .disabled(true) // Phase 2 feature
                }
            }
            
            Spacer()
        }
    }
    
    private func presetButton(_ preset: Preset) -> some View {
        Button(action: {
            appState.applyPreset(preset)
        }) {
            VStack(alignment: .leading, spacing: 4) {
                Text(preset.name)
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                Text("\(Int(preset.threshold))dB, \(Int(preset.margin * 1000))ms")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(8)
            .background(
                appState.selectedPreset?.id == preset.id ? Color.accentColor.opacity(0.2) : Color(NSColor.controlBackgroundColor),
                in: RoundedRectangle(cornerRadius: 6)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 6)
                    .stroke(
                        appState.selectedPreset?.id == preset.id ? Color.accentColor : Color.clear,
                        lineWidth: 1
                    )
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private var speedTab: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Speed Controls")
                .font(.headline)
            
            // Silent Speed
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("Silent Speed:")
                    Spacer()
                    Text("\(appState.silentSpeed, specifier: "%.0f")x")
                        .monospaced()
                        .foregroundColor(.secondary)
                }
                
                Slider(value: $appState.silentSpeed, in: 0...99, step: 1)
                
                Text("Speed multiplier for silent sections (0 = remove completely)")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            // Video Speed  
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("Video Speed:")
                    Spacer()
                    Text("\(appState.videoSpeed, specifier: "%.1f")x")
                        .monospaced()
                        .foregroundColor(.secondary)
                }
                
                Slider(value: $appState.videoSpeed, in: 0.1...99, step: 0.1)
                
                Text("Speed multiplier for loud sections")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
        }
    }
    
    private var timelineTab: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Timeline Settings")
                .font(.headline)
            
            // Frame Rate
            VStack(alignment: .leading, spacing: 8) {
                Text("Frame Rate:")
                
                Picker("Frame Rate", selection: $appState.frameRate) {
                    Text("23.976 fps").tag(23.976)
                    Text("24 fps").tag(24.0)
                    Text("25 fps").tag(25.0)
                    Text("29.97 fps").tag(29.97)
                    Text("30 fps").tag(30.0)
                    Text("50 fps").tag(50.0)
                    Text("59.94 fps").tag(59.94)
                    Text("60 fps").tag(60.0)
                }
                .pickerStyle(MenuPickerStyle())
            }
            
            // Resolution
            VStack(alignment: .leading, spacing: 8) {
                Text("Resolution:")
                
                HStack {
                    TextField("Width", value: Binding(
                        get: { Int(appState.resolution.width) },
                        set: { appState.resolution.width = CGFloat($0) }
                    ), format: .number)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    Text("×")
                    
                    TextField("Height", value: Binding(
                        get: { Int(appState.resolution.height) },
                        set: { appState.resolution.height = CGFloat($0) }
                    ), format: .number)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    Spacer()
                }
            }
            
            Spacer()
        }
    }
    
    private var renderingTab: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Rendering Options")
                .font(.headline)
            
            Text("These settings only apply when exporting rendered video files.")
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            // Video Codec (placeholder)
            VStack(alignment: .leading, spacing: 8) {
                Text("Video Codec:")
                
                Picker("Video Codec", selection: .constant("h264")) {
                    Text("H.264").tag("h264")
                    Text("H.265 (HEVC)").tag("h265")
                    Text("ProRes").tag("prores")
                }
                .pickerStyle(MenuPickerStyle())
                .disabled(true) // Phase 2 feature
            }
            
            // Audio Codec (placeholder)
            VStack(alignment: .leading, spacing: 8) {
                Text("Audio Codec:")
                
                Picker("Audio Codec", selection: .constant("aac")) {
                    Text("AAC").tag("aac")
                    Text("MP3").tag("mp3")
                    Text("PCM").tag("pcm")
                }
                .pickerStyle(MenuPickerStyle())
                .disabled(true) // Phase 2 feature
            }
            
            Spacer()
        }
    }
    
    private var footer: some View {
        HStack {
            Button("Reset to Defaults") {
                resetToDefaults()
            }
            
            Spacer()
            
            Button("Cancel") {
                dismiss()
            }
            
            Button("Apply") {
                dismiss()
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
    
    private func resetToDefaults() {
        appState.threshold = -30.0
        appState.margin = 0.2
        appState.silentSpeed = 0.0
        appState.videoSpeed = 1.0
        appState.editMethod = "auto"
        appState.frameRate = 30.0
        appState.resolution = CGSize(width: 1920, height: 1080)
        appState.selectedPreset = nil
    }
}