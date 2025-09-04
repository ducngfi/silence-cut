import Foundation

struct ProcessingStats: Codable {
    let originalDuration: Double
    let editedDuration: Double
    let removedDuration: Double
    let cutsCount: Int
    let fileSize: Int64
    let processingTime: TimeInterval
    
    var removalPercentage: Double {
        guard originalDuration > 0 else { return 0 }
        return (removedDuration / originalDuration) * 100
    }
    
    var timeSavedFormatted: String {
        let minutes = Int(removedDuration) / 60
        let seconds = Int(removedDuration) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    var originalDurationFormatted: String {
        return formatDuration(originalDuration)
    }
    
    var editedDurationFormatted: String {
        return formatDuration(editedDuration)
    }
    
    private func formatDuration(_ duration: Double) -> String {
        let hours = Int(duration) / 3600
        let minutes = (Int(duration) % 3600) / 60
        let seconds = Int(duration) % 60
        
        if hours > 0 {
            return String(format: "%02d:%02d:%02d", hours, minutes, seconds)
        } else {
            return String(format: "%02d:%02d", minutes, seconds)
        }
    }
}