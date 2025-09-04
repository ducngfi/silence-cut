# SilenceCut - macOS Video Silence Removal Tool

**SilenceCut** is a native macOS application that automatically removes silence from video and audio files, exporting timeline files compatible with professional video editing software.

![macOS](https://img.shields.io/badge/macOS-12.0+-blue) ![Swift](https://img.shields.io/badge/Swift-5.9+-orange) ![SwiftUI](https://img.shields.io/badge/SwiftUI-4.0+-green) ![Status](https://img.shields.io/badge/Status-Production%20Ready-brightgreen)

## ✨ Features

### Core Functionality
- **🎬 Drag & Drop Interface** - Simply drag video or audio files into the app
- **🎚️ Real-time Settings** - Adjust silence detection threshold and margin with live sliders
- **📤 Professional Export** - Export timeline files for DaVinci Resolve, Premiere Pro, Final Cut Pro, and EDL
- **📁 Custom Output** - Choose where to save your timeline files with directory selection
- **⚡ Async Processing** - Non-blocking UI with real-time progress updates
- **✅ Smart Dialogs** - Clear success and error messages with file path information

### Advanced Features
- **🎯 Built-in Presets** - Optimized settings for Podcast, Lecture, Music, Aggressive, and Conservative editing
- **📊 Processing Statistics** - View original duration, edited duration, and removal percentage
- **🛡️ Robust Processing** - Timeout protection and safe subprocess management
- **🔄 Error Recovery** - Comprehensive error handling with user-friendly messages

## 🚀 Quick Start

### Requirements
- macOS 12.0 (Monterey) or later
- Python 3.8+ with auto-editor installed
- 4GB RAM minimum (8GB recommended)

### Installation

1. **Install auto-editor Python package:**
   ```bash
   pip install auto-editor
   ```

2. **Clone and build SilenceCut:**
   ```bash
   git clone <repository-url>
   cd video-auto-editor/SilenceCut
   swift build
   ```

3. **Run the application:**
   ```bash
   ./.build/debug/SilenceCut
   ```

### Usage

1. **Import File** - Drag and drop a video or audio file into the app
2. **Adjust Settings** - Use the threshold and margin sliders to fine-tune silence detection
3. **Choose Output** - Click "Choose..." to select where to save the timeline file
4. **Export** - Click "Export Timeline" to process and create your timeline file
5. **Import to Editor** - Import the generated timeline file into your video editor

## 🎛️ Settings Guide

### Audio Detection Settings

| Setting | Range | Default | Description |
|---------|-------|---------|-------------|
| **Threshold** | -80dB to -10dB | -30dB | Audio level below which content is considered silent |
| **Margin** | 0 to 5000ms | 200ms | Buffer time added around detected speech |

### Export Formats

| Format | Extension | Compatible With |
|--------|-----------|-----------------|
| **DaVinci Resolve** | `.fcpxml` | DaVinci Resolve 16+ |
| **Adobe Premiere Pro** | `.xml` | Premiere Pro CC |
| **Final Cut Pro** | `.fcpxml` | Final Cut Pro X |
| **EDL** | `.edl` | Universal timeline format |

### Built-in Presets

| Preset | Threshold | Margin | Best For |
|--------|-----------|--------|----------|
| **Podcast** | -30dB | 0.2s | Speech content with clear audio |
| **Lecture** | -35dB | 0.5s | Educational content, conservative cutting |
| **Music** | -40dB | 0.3s | Music content with quiet passages |
| **Aggressive** | -25dB | 0.1s | Maximum silence removal |
| **Conservative** | -40dB | 0.5s | Minimal cutting, preserves nuance |

## 📁 Supported File Formats

### Video Formats
- MP4, MOV, MKV, AVI, WEBM

### Audio Formats  
- WAV, MP3, M4A, AAC, FLAC

## 🏗️ Project Structure

```
video-auto-editor/
├── SilenceCut/                  # ✅ Native macOS SwiftUI application
├── auto-editor/                 # Auto-editor CLI engine
├── docs/                        # Project documentation
├── PROJECT_STATUS.md            # Current development status
├── SILENCECUT_IMPLEMENTATION_PLAN.md  # Development roadmap
├── PROJECT_STRUCTURE.md         # Detailed project organization
└── CLAUDE.md                   # Development guidance
```

## 🛠️ Development

### Building from Source

```bash
# Navigate to the SilenceCut directory
cd SilenceCut

# Build debug version
swift build

# Build release version
swift build -c release

# Run the application
./.build/debug/SilenceCut
```

### Dependencies

**Runtime Dependencies:**
- Python 3.8+ with auto-editor package
- FFmpeg (bundled with auto-editor)

**Development Dependencies:**
- Swift 5.9+
- SwiftUI 4.0+
- Xcode 15+ or Swift toolchain

### Architecture

SilenceCut follows a clean SwiftUI + Services architecture:

- **Models** - AppState, ExportFormat, Preset data models
- **Views** - SwiftUI interface components (MainWindow, ProcessingView, DropZone)
- **Services** - Business logic (AutoEditorService, ProcessingManager)

## 📊 Current Status

**✅ Phase 1 (MVP) - COMPLETED**
- Full native macOS application with core features
- All major video editing timeline export formats
- Drag & drop interface with real-time settings
- Async processing with progress indication
- Output directory selection and success dialogs

**🔄 Phase 2 (Enhanced) - IN PROGRESS**
- Waveform visualization
- Preview functionality
- Advanced settings panel
- Rendered video export option

*For detailed status information, see [PROJECT_STATUS.md](PROJECT_STATUS.md)*

## 🎯 Use Cases

### Content Creators
- **YouTube Videos** - Remove dead air and awkward pauses
- **Tutorials** - Clean up screen recordings and voiceovers
- **Interviews** - Remove silence between questions and answers

### Professional Editors  
- **Documentary Work** - Clean up interview footage efficiently
- **Corporate Videos** - Remove pauses in presentations and meetings
- **Podcast Production** - Export clean timelines for video podcast editing

### Educational Content
- **Lecture Recordings** - Remove long pauses while preserving content
- **Online Courses** - Create engaging content by removing dead time

## 🤝 Contributing

This project is designed to be simple and focused. If you'd like to contribute:

1. Check [PROJECT_STATUS.md](PROJECT_STATUS.md) for current priorities
2. Review [SILENCECUT_IMPLEMENTATION_PLAN.md](SILENCECUT_IMPLEMENTATION_PLAN.md) for planned features
3. Follow the existing SwiftUI architecture patterns
4. Test with various file formats and edge cases

## 📄 License

This project builds upon the auto-editor engine. Please see individual component licenses for details.

## 🙏 Acknowledgments

- **auto-editor** - The powerful media processing engine that makes this GUI possible
- **SwiftUI** - For enabling rapid native macOS development
- **FFmpeg** - The multimedia processing foundation

## 📞 Support

For issues and feature requests:
- Check [PROJECT_STATUS.md](PROJECT_STATUS.md) for known issues
- Review the settings guide above for usage help
- Ensure auto-editor is properly installed with `pip install auto-editor`

---

**SilenceCut** - Turning hours of footage into minutes of content, one silence at a time. 🎬✂️