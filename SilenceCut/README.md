# SilenceCut - macOS Silence Removal Application

A native macOS application that provides a graphical interface for the auto-editor engine, enabling users to automatically remove silence from audio and video files and export timeline files compatible with DaVinci Resolve, Adobe Premiere Pro, and Final Cut Pro.

## Features

### Core Functionality
- **Drag & Drop Interface**: Simply drag video or audio files into the app
- **Real-time Parameter Adjustment**: Threshold (-80dB to -10dB) and margin (0-5000ms) sliders
- **Professional Timeline Export**: Export to DaVinci Resolve, Premiere Pro, Final Cut Pro, and EDL formats
- **Built-in Presets**: Podcast, Lecture, Music, Aggressive, and Conservative presets
- **Processing Statistics**: See original duration, edited duration, and time saved

### Supported Formats

**Input:**
- **Video**: MP4, MOV, MKV, AVI, WEBM
- **Audio**: WAV, MP3, M4A, AAC, FLAC

**Export:**
- DaVinci Resolve (.xml, .fcpxml)
- Adobe Premiere Pro (.xml)
- Final Cut Pro (.fcpxml)
- Universal EDL (.edl)

## System Requirements

- macOS 12.0 (Monterey) or later
- Apple Silicon or Intel (64-bit)
- 4GB RAM minimum, 8GB recommended
- Python 3.8+ (for auto-editor integration)

## Building from Source

### Prerequisites
- Xcode 14.0 or later
- Swift 5.9 or later
- Python 3.8+ with auto-editor

### Build Steps

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd video-auto-editor/SilenceCut
   ```

2. **Install auto-editor dependencies:**
   ```bash
   cd ../auto-editor
   pip install -e .
   ```

3. **Build the Swift package:**
   ```bash
   cd ../SilenceCut
   swift build
   ```

4. **Run the application:**
   ```bash
   swift run SilenceCut
   ```

### Creating an App Bundle

To create a proper macOS app bundle:

1. Open the project in Xcode or use the command line
2. Build for release: `swift build -c release`
3. The bundled auto-editor Python package is included in `Sources/SilenceCut/Resources/`

## Architecture

The application follows a layered architecture:

```
┌─────────────────────────────────────┐
│        SwiftUI/AppKit GUI           │  <- User Interface Layer
├─────────────────────────────────────┤
│     Swift Controller Layer          │  <- Business Logic
├─────────────────────────────────────┤
│  Process Manager | Settings Manager │  <- Integration Layer
├─────────────────────────────────────┤
│      auto-editor CLI (Bundled)      │  <- Core Processing Engine
└─────────────────────────────────────┘
```

### Key Components

- **AppState**: Global application state management
- **AutoEditorService**: CLI integration and subprocess management
- **ProcessingManager**: Coordinates file processing workflow
- **MainWindow**: Primary UI with drag & drop
- **ProcessingView**: Shows statistics and progress
- **AdvancedSettingsView**: Tabbed advanced options panel

## Usage

1. **Import Media**: Drag a video or audio file into the drop zone, or click to browse
2. **Adjust Settings**: Use the threshold and margin sliders to fine-tune detection
3. **Choose Export Format**: Select your preferred timeline format from the dropdown
4. **Export**: Click "Export Timeline" to process and save the timeline file
5. **Import to NLE**: Import the generated timeline file into your video editing software

### Presets

- **Podcast** (-30dB, 0.2s): Optimized for speech content
- **Lecture** (-35dB, 0.5s): Conservative cutting for educational content  
- **Music** (-40dB, 0.3s): Preserve quiet musical passages
- **Aggressive** (-25dB, 0.1s): Maximum silence removal
- **Conservative** (-40dB, 0.5s): Minimal cutting, preserve content

## Settings Mapping

| UI Control | CLI Parameter | Range/Values |
|------------|---------------|--------------|
| Threshold Slider | `--edit audio:threshold=X` | -80dB to -10dB |
| Margin Input | `--edit audio:margin=Xs` | 0.0s to 5.0s |
| Export Format | `--export FORMAT` | premiere, resolve, final-cut-pro, edl |
| Silent Speed | `--silent-speed X` | 0 to 99 |
| Video Speed | `--video-speed X` | 0.1 to 99 |

## Development Status

### Phase 1 MVP - ✅ Completed
- [x] Basic UI with file import
- [x] Threshold and margin controls
- [x] Integration with auto-editor CLI
- [x] Timeline export (all formats)
- [x] Progress indication
- [x] Basic error handling
- [x] Advanced settings panel
- [x] Preset system

### Phase 2 Enhancements - 🔄 In Progress
- [ ] Waveform visualization
- [ ] Preview functionality
- [ ] Batch processing
- [ ] Custom preset creation

### Phase 3 Polish - 📅 Planned
- [ ] Performance optimization
- [ ] App Store preparation
- [ ] Code signing and notarization
- [ ] Comprehensive testing

## License

This project is built on top of auto-editor, which is in the Public Domain. SilenceCut GUI components are subject to their respective licenses.

## Contributing

Please refer to the main project's contributing guidelines and the implementation plan in `SILENCECUT_IMPLEMENTATION_PLAN.md`.

## Support

For issues related to:
- **GUI Application**: Report issues in this repository
- **auto-editor Core**: Report issues in the [auto-editor repository](https://github.com/WyattBlue/auto-editor)
- **File Format Support**: Check auto-editor documentation

## Acknowledgments

- Built on top of [auto-editor](https://github.com/WyattBlue/auto-editor) by WyattBlue
- Uses FFmpeg for media processing
- SwiftUI for native macOS interface