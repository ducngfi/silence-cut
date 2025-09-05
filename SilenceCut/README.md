# SilenceCut - macOS Silence Removal Application

A native macOS application that provides a graphical interface for the auto-editor engine, enabling users to automatically remove silence from audio and video files and export timeline files compatible with DaVinci Resolve, Adobe Premiere Pro, and Final Cut Pro.

## 🚀 Installation

### Download Release
**Latest Version**: [SilenceCut-1.0.0.dmg](SilenceCut-1.0.0.dmg) (13.9MB)

### Installation Steps
1. **Download** the DMG file above
2. **Open** the DMG and drag SilenceCut to Applications folder
3. **Launch** SilenceCut from Applications
4. **If Gatekeeper blocks the app** (macOS Sequoia 15.5):
   - Go to **System Settings → Privacy & Security**
   - Scroll to the Security section
   - Click **"Open Anyway"** next to SilenceCut
   - Enter password/Touch ID to confirm
5. **Done!** The app will run normally from now on

## ✨ Features

### Core Functionality
- **File Picker & Drag & Drop**: Browse files or drag video/audio files directly into the app
- **Real-time Parameter Adjustment**: Threshold (-80dB to -10dB) and margin (0-5000ms) sliders
- **Professional Timeline Export**: Export to DaVinci Resolve, Premiere Pro, Final Cut Pro, and EDL formats
- **Built-in Presets**: Podcast, Lecture, Music, Aggressive, and Conservative presets
- **Processing Statistics**: See original duration, edited duration, and time saved
- **Output Directory Selection**: Choose where to save timeline files

### Supported Formats

**Input:**
- **Video**: MP4, MOV, MKV, AVI, WEBM
- **Audio**: WAV, MP3, M4A, AAC, FLAC

**Export:**
- DaVinci Resolve (.xml, .fcpxml)
- Adobe Premiere Pro (.xml)
- Final Cut Pro (.fcpxml)
- Universal EDL (.edl)

## 💻 System Requirements

- macOS 13.0 (Ventura) or later
- Apple Silicon or Intel (64-bit)
- 4GB RAM minimum, 8GB recommended
- Python 3.8+ with auto-editor (auto-installed)

## 🎯 Usage

1. **Import Media**: Click "Drag video or audio file here" to browse, or drag files directly
2. **Adjust Settings**: Use the threshold and margin sliders to fine-tune detection
3. **Choose Export Format**: Select your preferred timeline format from the dropdown
4. **Select Output Directory**: Choose where to save the timeline file
5. **Export**: Click "Export Timeline" to process and save the timeline file
6. **Import to NLE**: Import the generated timeline file into your video editing software

### 🎛️ Presets

- **Podcast** (-30dB, 0.2s): Optimized for speech content
- **Lecture** (-35dB, 0.5s): Conservative cutting for educational content  
- **Music** (-40dB, 0.3s): Preserve quiet musical passages
- **Aggressive** (-25dB, 0.1s): Maximum silence removal
- **Conservative** (-40dB, 0.5s): Minimal cutting, preserve content

## 🔧 Building from Source

### Prerequisites
- Xcode 14.0 or later
- Swift 5.9 or later

### Build Steps

1. **Clone the repository:**
   ```bash
   git clone https://github.com/ducngfi/silence-cut.git
   cd silence-cut/SilenceCut
   ```

2. **Build the application:**
   ```bash
   swift build -c release
   ```

3. **Create app bundle:**
   ```bash
   ./create_app_bundle.sh
   ```

4. **Run the application:**
   ```bash
   open SilenceCut.app
   ```

### Creating Distribution DMG

The repository includes the production-ready DMG. To create your own:

1. Build the app bundle as above
2. The auto-editor Python package is bundled in `Sources/SilenceCut/Resources/auto_editor/`
3. Use `create_app_bundle.sh` script for proper app bundle creation

## 🏗️ Architecture

The application follows a layered architecture:

```
┌─────────────────────────────────────┐
│        SwiftUI/AppKit GUI           │  ← User Interface Layer
├─────────────────────────────────────┤
│     Swift Controller Layer          │  ← Business Logic
├─────────────────────────────────────┤
│  Process Manager | Settings Manager │  ← Integration Layer
├─────────────────────────────────────┤
│      auto-editor CLI (Bundled)      │  ← Core Processing Engine
└─────────────────────────────────────┘
```

### Key Components

- **AppState**: Global application state management with debug logging
- **AutoEditorService**: CLI integration and subprocess management with timeout protection
- **ProcessingManager**: Coordinates file processing workflow
- **DropZone**: Enhanced file picker and drag & drop with comprehensive error handling
- **ProcessingView**: Real-time statistics and progress indication
- **AdvancedSettingsView**: Tabbed advanced options panel

## ⚙️ Settings Mapping

| UI Control | CLI Parameter | Range/Values |
|------------|---------------|--------------|
| Threshold Slider | `--edit audio:threshold=X` | -80dB to -10dB |
| Margin Input | `--edit audio:margin=Xs` | 0.0s to 5.0s |
| Export Format | `--export FORMAT` | premiere, resolve, final-cut-pro, edl |
| Silent Speed | `--silent-speed X` | 0 to 99 |
| Video Speed | `--video-speed X` | 0.1 to 99 |

## 📋 Development Status

### ✅ Phase 1 MVP - Completed
- [x] Basic UI with file import (both picker and drag & drop)
- [x] Threshold and margin controls
- [x] Integration with auto-editor CLI
- [x] Timeline export (all formats)
- [x] Progress indication and error handling
- [x] Advanced settings panel
- [x] Preset system
- [x] Output directory selection
- [x] App hanging protection with timeout handling
- [x] macOS Sequoia compatibility and file picker fixes

### 🔄 Phase 2 Enhancements - Future
- [ ] Waveform visualization
- [ ] Preview functionality
- [ ] Batch processing
- [ ] Custom preset creation

### 📅 Phase 3 Polish - Planned
- [ ] Performance optimization
- [ ] App Store preparation (code signing and notarization)
- [ ] Comprehensive testing suite

## 🛠️ Technical Details

### macOS Integration
- **Sandboxed app** with proper entitlements for file access
- **Info.plist** configured for macOS Sequoia 15.5 compatibility
- **UTType support** for modern file type handling
- **Security-scoped bookmarks** for file access persistence
- **XPC service compatibility** resolved for system file dialogs

### File Processing
- **Bundled auto-editor** (Python package included in app bundle)
- **Subprocess management** with timeout protection and thread safety
- **Comprehensive error handling** with user-friendly messages
- **Debug logging** for troubleshooting and development

## 🐛 Troubleshooting

### Common Issues

**File picker doesn't open:**
- Ensure you're using macOS 13.0+
- Try "Open Anyway" in System Settings if Gatekeeper blocks the app
- Drag & drop always works as an alternative

**Processing fails:**
- Check that the file format is supported
- Ensure sufficient disk space for output files
- Review Console.app for detailed error messages

**App crashes on launch:**
- Verify macOS version compatibility
- Check System Settings → Privacy & Security for any blocks

## 📄 License

This project is built on top of auto-editor, which is in the Public Domain. SilenceCut GUI components follow the same license model.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes with appropriate tests
4. Submit a pull request with detailed description

## 💬 Support

For issues related to:
- **SilenceCut GUI**: Report issues in this repository
- **auto-editor Core**: Visit [auto-editor repository](https://github.com/WyattBlue/auto-editor)
- **macOS-specific issues**: Include system version and Console.app logs

## 🙏 Acknowledgments

- Built on top of [auto-editor](https://github.com/WyattBlue/auto-editor) by WyattBlue
- Uses FFmpeg for media processing
- SwiftUI and AppKit for native macOS interface
- Thanks to the open-source community for tools and libraries

---

**Ready for production use** • **macOS Sequoia compatible** • **File picker working** ✅