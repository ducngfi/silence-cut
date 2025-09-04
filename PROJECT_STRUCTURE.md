# Project Directory Structure

This document outlines the organization and purpose of directories and files in the video-auto-editor project.

## Root Directory

```
video-auto-editor/
├── auto-editor/                    # Complete auto-editor CLI tool (submodule/copy)
├── SilenceCut/                     # ✅ Native macOS SwiftUI application (COMPLETED)
├── docs/                           # Project documentation and specifications
├── CLAUDE.md                      # Claude Code guidance file
├── PROJECT_STRUCTURE.md           # This file
├── SILENCECUT_IMPLEMENTATION_PLAN.md # Detailed implementation plan and status
├── README.md                      # Project overview and quick start guide
└── .gitignore                     # Git ignore rules
```

## auto-editor/ - Core Media Processing Engine

The `auto-editor` directory contains the complete auto-editor project - a mature, production-ready command-line tool for automatic video editing.

```
auto-editor/
├── src/                  # Nim source code (main implementation)
│   ├── main.nim         # CLI entry point and argument parsing
│   ├── edit.nim         # Core editing logic and timeline processing
│   ├── ffmpeg.nim       # FFmpeg integration and media handling
│   ├── av.nim           # Audio/video container management
│   ├── timeline.nim     # Timeline data structures and operations
│   ├── analyze/         # Media analysis algorithms
│   │   ├── audio.nim    # Audio loudness detection
│   │   └── motion.nim   # Video motion detection
│   ├── exports/         # Timeline export formats
│   │   ├── premiere.nim # Adobe Premiere Pro XML export
│   │   ├── resolve.nim  # DaVinci Resolve XML export
│   │   ├── finalcut.nim # Final Cut Pro FCPXML export
│   │   └── edl.nim      # EDL format export
│   ├── cmds/            # Subcommands (info, desc, cache, etc.)
│   ├── render/          # Video rendering and encoding
│   ├── util/            # Utility functions and helpers
│   └── palet/           # Expression parsing for edit decisions
├── auto_editor/         # Python wrapper package
│   ├── __main__.py      # Python entry point (downloads/runs binary)
│   └── __init__.py      # Package initialization
├── tests/               # Test files
│   ├── rationals.nim    # Nim test suite
│   ├── test.py          # Python test utilities
│   └── ffwrapper.py     # FFmpeg wrapper tests
├── docs/                # auto-editor documentation
│   ├── src/             # Documentation source files
│   ├── Makefile         # Documentation build system
│   └── package.json     # Node.js dependencies for docs site
├── resources/           # Static resources and assets
├── patches/             # Source code patches for dependencies
├── ae.nimble            # Nimble build configuration and tasks
├── pyproject.toml       # Python package configuration
├── example.mp4          # Sample video file for testing
└── README.md            # auto-editor project README
```

## SilenceCut/ - macOS GUI Application ✅ COMPLETED

The `SilenceCut` directory contains the complete native macOS SwiftUI application that provides a user-friendly GUI wrapper around the auto-editor CLI tool.

```
SilenceCut/
├── Package.swift                   # Swift Package Manager configuration
├── Sources/
│   └── SilenceCut/
│       ├── SilenceCutApp.swift    # Main SwiftUI app entry point
│       ├── Models/                # Data models and state management
│       │   ├── AppState.swift     # Central app state with @Published properties
│       │   ├── ExportFormat.swift # Timeline export format definitions
│       │   ├── Preset.swift       # Audio detection preset configurations
│       │   └── ProcessingStats.swift # Processing statistics model
│       ├── Views/                 # SwiftUI user interface views
│       │   ├── MainWindow.swift   # Main app window with drag-drop
│       │   ├── ProcessingView.swift # File processing interface
│       │   ├── DropZone.swift     # File drag & drop component
│       │   └── AdvancedSettingsView.swift # Advanced settings panel
│       ├── Services/              # Business logic and auto-editor integration
│       │   ├── AutoEditorService.swift # CLI tool wrapper with subprocess management
│       │   └── ProcessingManager.swift # Async processing coordinator
│       └── Resources/             # App resources (if any)
└── .build/                        # Swift build output directory
    └── debug/
        └── SilenceCut            # Compiled executable
```

### Key Components in SilenceCut/

**Application Architecture:**
- **SilenceCutApp.swift**: SwiftUI app lifecycle, window management, settings integration
- **AppState.swift**: Observable state management with real-time UI updates
- **MainWindow.swift**: Primary UI with drag-drop zone, threshold/margin controls, export options
- **ProcessingView.swift**: Post-file-load interface with waveform placeholder and export controls

**Core Services:**
- **AutoEditorService.swift**: Manages auto-editor subprocess execution with timeout protection
- **ProcessingManager.swift**: Coordinates async processing workflow and UI state updates

**Data Models:**
- **ExportFormat.swift**: Timeline export formats (DaVinci Resolve, Premiere Pro, Final Cut Pro, EDL)
- **Preset.swift**: Built-in presets for different content types (Podcast, Lecture, Music, etc.)
- **ProcessingStats.swift**: Statistics tracking for processing results

### Features Implemented:
- ✅ Drag & drop file import with format validation
- ✅ Real-time threshold and margin adjustment with sliders
- ✅ Multiple timeline export formats
- ✅ Output directory selection with "Choose..." dialog
- ✅ Async processing with progress indication
- ✅ Success/error dialog system
- ✅ Timeout protection and proper subprocess management
- ✅ Built-in preset system for common use cases
```

### Key Source Files in auto-editor/src/

- **main.nim**: Command-line interface, argument parsing, program flow control
- **edit.nim**: Core editing algorithms, silence detection, timeline generation
- **ffmpeg.nim**: FFmpeg library integration, codec handling, media I/O
- **timeline.nim**: Timeline data structures, clip management, export preparation
- **analyze/**: Media analysis modules for different detection methods
- **exports/**: Format-specific exporters for various video editing software
- **render/**: Video/audio rendering and encoding functionality
- **util/**: Shared utilities (color handling, progress bars, file operations)

## docs/ - Project Documentation

Contains the Product Requirements Document and specifications for the SilenceCut macOS GUI application.

```
docs/
└── PRD.md              # Complete Product Requirements Document
                        # Defines SilenceCut GUI specifications, UI mockups,
                        # technical requirements, and development phases
```

The PRD includes:
- Executive summary and target users
- Complete UI specifications with ASCII mockups
- Feature requirements and settings mapping
- Technical architecture plans
- Development phases and success metrics
- CLI-to-GUI parameter mapping tables

## Build System & Configuration Files

### auto-editor Build System
- **ae.nimble**: Nimble package manager configuration with custom tasks
  - `nimble make`: Build optimized binary
  - `nimble test`: Run test suite
  - `nimble makeff`: Build FFmpeg from source with custom configuration
  - `nimble windows`: Cross-compile for Windows
- **pyproject.toml**: Python package configuration for pip installation

### Documentation
- **docs/Makefile**: Documentation build system using custom Nim-based generator
- **docs/package.json**: Node.js dependencies for local development server

## Development Workflow

1. **Core Engine Development**: Work in `auto-editor/src/` using Nim
2. **Python Wrapper**: Modify `auto-editor/auto_editor/` for distribution
3. **✅ GUI Development**: SilenceCut app is complete - work in `SilenceCut/Sources/SilenceCut/`
4. **Testing**: Use files in `auto-editor/tests/` and `example.mp4` for CLI; test GUI with drag & drop
5. **Documentation**: Reference `docs/PRD.md`, `SILENCECUT_IMPLEMENTATION_PLAN.md`, and update as needed

### Development Commands

**SilenceCut GUI Application:**
```bash
# Build and run (development)
cd SilenceCut && swift build && ./.build/debug/SilenceCut

# Build release version
cd SilenceCut && swift build -c release
```

**auto-editor CLI Tool:**
```bash
# Build optimized binary
cd auto-editor && nimble make

# Install Python package globally
cd auto-editor && pip install -e .
```

## File Types by Purpose

**Source Code:**
- `.nim` files: Core implementation in Nim language (auto-editor)
- `.py` files: Python wrapper and utilities (auto-editor)
- `.swift` files: macOS SwiftUI application (SilenceCut)

**Configuration:**
- `.nimble`: Nim package configuration (auto-editor)
- `.toml`: Python package configuration (auto-editor)
- `Package.swift`: Swift Package Manager configuration (SilenceCut)
- `Makefile`: Build automation (auto-editor docs)
- `package.json`: Node.js dependencies (auto-editor docs)

**Documentation:**
- `.md` files: Markdown documentation
- `PRD.md`: Product requirements specification

**Resources:**
- `.mp4`: Sample media files for testing
- `patches/`: Source patches for dependencies

This structure separates the mature auto-editor CLI tool from the completed SilenceCut GUI application. Both components are now production-ready and fully functional.

## Project Status Summary

- ✅ **auto-editor CLI**: Mature, feature-complete media processing engine
- ✅ **SilenceCut GUI**: Complete native macOS application with full MVP feature set
- ✅ **Integration**: Seamless CLI-to-GUI wrapper with async processing
- ✅ **Documentation**: Comprehensive PRD, implementation plan, and guidance files