import Foundation

struct Preset: Identifiable, Hashable, Codable {
    let id = UUID()
    let name: String
    let threshold: Double // dB
    let margin: Double // seconds
    let description: String
    
    // Default presets as specified in PRD
    static let builtInPresets: [Preset] = [
        Preset(
            name: "Podcast",
            threshold: -30.0,
            margin: 0.2,
            description: "Optimized for speech content"
        ),
        Preset(
            name: "Lecture", 
            threshold: -35.0,
            margin: 0.5,
            description: "Conservative cutting for educational content"
        ),
        Preset(
            name: "Music",
            threshold: -40.0,
            margin: 0.3,
            description: "Preserve quiet musical passages"
        ),
        Preset(
            name: "Aggressive",
            threshold: -25.0,
            margin: 0.1,
            description: "Maximum silence removal"
        ),
        Preset(
            name: "Conservative",
            threshold: -40.0,
            margin: 0.5,
            description: "Minimal cutting, preserve content"
        )
    ]
}