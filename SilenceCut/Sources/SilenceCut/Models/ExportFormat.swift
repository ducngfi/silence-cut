import Foundation

enum ExportFormat: String, CaseIterable, Identifiable {
    case davinci = "resolve"
    case premiere = "premiere" 
    case finalcut = "final-cut-pro"
    case edl = "edl"
    
    var id: String { rawValue }
    
    var displayName: String {
        switch self {
        case .davinci:
            return "DaVinci Resolve (.fcpxml)"
        case .premiere:
            return "Adobe Premiere Pro (.xml)"
        case .finalcut:
            return "Final Cut Pro (.fcpxml)"
        case .edl:
            return "Universal EDL (.edl)"
        }
    }
    
    var fileExtension: String {
        switch self {
        case .davinci, .finalcut:
            return "fcpxml"
        case .premiere:
            return "xml"
        case .edl:
            return "edl"
        }
    }
    
    var cliParameter: String {
        return rawValue
    }
}