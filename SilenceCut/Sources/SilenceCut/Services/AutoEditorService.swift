import Foundation
import SwiftUI

@MainActor
class AutoEditorService: ObservableObject {
    private var currentProcess: Process?
    private let fileManager = FileManager.default
    
    // Bundle resource paths
    private var autoEditorPythonPath: String? {
        guard let resourcePath = Bundle.main.resourcePath else { return nil }
        return resourcePath
    }
    
    private var pythonExecutable: String {
        // Use the Python that has auto-editor installed
        let workingPython = "/Users/duc/.pyenv/shims/python3"
        
        // Verify it exists and is executable
        if fileManager.isExecutableFile(atPath: workingPython) {
            print("DEBUG: Using pyenv Python with auto-editor: \(workingPython)")
            return workingPython
        }
        
        // Fallback to testing other paths
        let possiblePaths = [
            "/opt/homebrew/bin/python3",
            "/usr/local/bin/python3", 
            "/usr/bin/python3"
        ]
        
        for pythonPath in possiblePaths {
            if fileManager.isExecutableFile(atPath: pythonPath) {
                print("DEBUG: Trying fallback Python: \(pythonPath)")
                return pythonPath
            }
        }
        
        print("DEBUG: Using system python3 from PATH")
        return "python3"
    }
    
    func processFile(
        inputURL: URL,
        appState: AppState,
        progressHandler: @escaping (Double, String) -> Void,
        completionHandler: @escaping (Result<URL, AutoEditorError>) -> Void
    ) {
        Task {
            do {
                let outputURL = try await executeAutoEditor(
                    inputURL: inputURL,
                    settings: appState,
                    progressHandler: progressHandler
                )
                completionHandler(.success(outputURL))
            } catch let error as AutoEditorError {
                completionHandler(.failure(error))
            } catch {
                completionHandler(.failure(.unknown(error.localizedDescription)))
            }
        }
    }
    
    private func executeAutoEditor(
        inputURL: URL,
        settings: AppState,
        progressHandler: @escaping (Double, String) -> Void
    ) async throws -> URL {
        
        // Prepare output directory
        let tempDir = URL(fileURLWithPath: NSTemporaryDirectory())
        let outputDir = tempDir.appendingPathComponent("SilenceCut_\(UUID().uuidString)")
        try fileManager.createDirectory(at: outputDir, withIntermediateDirectories: true)
        
        // Generate output filename
        let inputFilename = inputURL.deletingPathExtension().lastPathComponent
        let outputExtension = settings.selectedExportFormat.fileExtension
        let outputURL = outputDir.appendingPathComponent("\(inputFilename)_timeline.\(outputExtension)")
        
        // Build command arguments
        let arguments = buildCommandArguments(
            inputURL: inputURL,
            outputURL: outputURL,
            settings: settings
        )
        
        // Execute process
        return try await runAutoEditorProcess(
            arguments: arguments,
            outputURL: outputURL,
            progressHandler: progressHandler
        )
    }
    
    private func buildCommandArguments(
        inputURL: URL,
        outputURL: URL,
        settings: AppState
    ) -> [String] {
        var args: [String] = []
        
        // Python module execution
        args.append("-m")
        args.append("auto_editor")
        
        // Input file
        args.append(inputURL.path)
        
        // Audio detection settings
        let thresholdDb = Int(settings.threshold)
        let marginSeconds = settings.margin
        args.append("--edit")
        args.append("audio:threshold=\(thresholdDb)dB")
        
        // Margin is a separate parameter
        args.append("--margin")
        args.append("\(marginSeconds)s")
        
        // Export format
        args.append("--export")
        args.append(settings.selectedExportFormat.cliParameter)
        
        // Output file
        args.append("--output")
        args.append(outputURL.path)
        
        // Speed settings
        args.append("--silent-speed")
        args.append(String(Int(settings.silentSpeed)))
        
        args.append("--video-speed")
        args.append(String(format: "%.1f", settings.videoSpeed))
        
        // Timeline settings
        if settings.frameRate != 30.0 {
            args.append("--frame-rate")
            args.append(String(format: "%.3f", settings.frameRate))
        }
        
        if settings.resolution != CGSize(width: 1920, height: 1080) {
            args.append("--resolution")
            args.append("\(Int(settings.resolution.width)),\(Int(settings.resolution.height))")
        }
        
        // Progress reporting
        args.append("--progress")
        args.append("machine")
        
        return args
    }
    
    private func runAutoEditorProcess(
        arguments: [String],
        outputURL: URL,
        progressHandler: @escaping (Double, String) -> Void
    ) async throws -> URL {
        
        return try await withCheckedThrowingContinuation { continuation in
            let process = Process()
            let pipe = Pipe()
            let errorPipe = Pipe()
            
            process.executableURL = URL(fileURLWithPath: pythonExecutable)
            process.arguments = arguments
            process.standardOutput = pipe
            process.standardError = errorPipe
            
            // Set environment for auto-editor execution
            var environment = ProcessInfo.processInfo.environment
            
            // Debug: print the python executable being used
            print("DEBUG: Using Python executable: \(pythonExecutable)")
            print("DEBUG: Command: \(pythonExecutable) \(arguments.joined(separator: " "))")
            
            process.environment = environment
            
            // Monitor output for progress
            let outputData = pipe.fileHandleForReading
            let errorData = errorPipe.fileHandleForReading
            
            var outputBuffer = ""
            var errorBuffer = ""
            
            outputData.readabilityHandler = { handle in
                let data = handle.availableData
                if !data.isEmpty {
                    if let string = String(data: data, encoding: .utf8) {
                        outputBuffer += string
                        DispatchQueue.main.async {
                            self.parseProgressOutput(outputBuffer, handler: progressHandler)
                        }
                    }
                }
            }
            
            errorData.readabilityHandler = { handle in
                let data = handle.availableData
                if !data.isEmpty {
                    if let string = String(data: data, encoding: .utf8) {
                        errorBuffer += string
                    }
                }
            }
            
            process.terminationHandler = { process in
                outputData.readabilityHandler = nil
                errorData.readabilityHandler = nil
                
                DispatchQueue.main.async {
                    if process.terminationStatus == 0 {
                        // Success - check if output file exists
                        if self.fileManager.fileExists(atPath: outputURL.path) {
                            continuation.resume(returning: outputURL)
                        } else {
                            continuation.resume(throwing: AutoEditorError.outputFileNotCreated)
                        }
                    } else {
                        // Failure
                        let errorMessage = errorBuffer.isEmpty ? "Process failed with status \(process.terminationStatus)" : errorBuffer
                        continuation.resume(throwing: AutoEditorError.processingFailed(errorMessage))
                    }
                }
            }
            
            // Store reference and start process
            currentProcess = process
            
            do {
                try process.run()
            } catch {
                continuation.resume(throwing: AutoEditorError.processStartFailed(error.localizedDescription))
            }
        }
    }
    
    private func parseProgressOutput(_ output: String, handler: @escaping (Double, String) -> Void) {
        // Parse machine-readable progress output from auto-editor
        // Format typically: "Progress: 45.2% - Analyzing audio..."
        
        let lines = output.components(separatedBy: .newlines)
        for line in lines {
            if line.contains("Progress:") {
                // Extract percentage
                if let percentRange = line.range(of: #"\d+\.?\d*%"#, options: .regularExpression) {
                    let percentString = String(line[percentRange])
                    if let percent = Double(percentString.replacingOccurrences(of: "%", with: "")) {
                        let progress = percent / 100.0
                        
                        // Extract status message
                        let components = line.components(separatedBy: " - ")
                        let status = components.count > 1 ? components[1] : "Processing..."
                        
                        handler(progress, status)
                    }
                }
            }
        }
    }
    
    func cancelCurrentOperation() {
        currentProcess?.terminate()
        currentProcess = nil
    }
}

// MARK: - Error Types
enum AutoEditorError: LocalizedError {
    case processStartFailed(String)
    case processingFailed(String) 
    case outputFileNotCreated
    case invalidInputFile
    case unknown(String)
    
    var errorDescription: String? {
        switch self {
        case .processStartFailed(let message):
            return "Failed to start auto-editor: \(message)"
        case .processingFailed(let message):
            return "Processing failed: \(message)"
        case .outputFileNotCreated:
            return "Output file was not created"
        case .invalidInputFile:
            return "Invalid input file"
        case .unknown(let message):
            return "Unknown error: \(message)"
        }
    }
}