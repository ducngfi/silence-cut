# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This repository contains a **MacOS application development project** for **SilenceCut**, a native GUI wrapper around the `auto-editor` command-line tool. The project has two main components:

1. **auto-editor/** - A complete Nim-based media processing engine with Python wrapper
2. **docs/** - Contains the PRD (Product Requirements Document) outlining the MacOS GUI application requirements

## Architecture

**auto-editor Engine:**
- Written primarily in **Nim** (high-performance compiled language)
- Core source in `auto-editor/src/` with main entry point at `src/main.nim`
- Python wrapper in `auto-editor/auto_editor/` that downloads and executes platform-specific binaries
- Handles video/audio analysis, silence detection, and export to various timeline formats
- Supports exports to DaVinci Resolve, Adobe Premiere Pro, Final Cut Pro, and others

**✅ SilenceCut GUI (COMPLETED):**
- Native MacOS SwiftUI application - fully functional
- Wraps auto-editor CLI with user-friendly interface
- Core functionality: drag-and-drop video files, adjust silence detection parameters, export timeline files
- Features: async processing, timeout handling, output directory selection, success/error dialogs

## Key Development Commands

### auto-editor (Nim/Python)
```bash
# Build auto-editor binary from Nim source
cd auto-editor && nimble make

# Run tests
cd auto-editor && nimble test

# Build with FFmpeg from source (advanced)
cd auto-editor && nimble makeff

# Cross-compile for Windows
cd auto-editor && nimble windows

# Run Python wrapper (downloads binary automatically)
cd auto-editor && python -m auto_editor

# Install as Python package
cd auto-editor && pip install -e .
```

### SilenceCut (macOS App)
```bash
# Build and run SilenceCut GUI application
cd SilenceCut && swift build && ./.build/debug/SilenceCut

# Build in release mode
cd SilenceCut && swift build -c release

# Run tests (when available)
cd SilenceCut && swift test
```

### Documentation Site
```bash
# Build and serve docs locally
cd auto-editor/docs && make local

# Build static documentation
cd auto-editor/docs && make html
```

## Code Organization

**auto-editor/src/main.nim** - Main CLI argument parsing and program entry
**auto-editor/src/edit.nim** - Core editing logic and timeline processing
**auto-editor/src/ffmpeg.nim** - FFmpeg integration and media processing
**auto-editor/src/exports/** - Timeline export formats (XML, FCPXML, EDL)
**auto-editor/src/analyze/** - Audio/video analysis algorithms
**auto-editor/src/util/** - Utility functions and helpers

**SilenceCut/Sources/SilenceCut/** - macOS SwiftUI application source
**SilenceCut/Sources/SilenceCut/Models/** - Data models (AppState, ExportFormat, Preset)
**SilenceCut/Sources/SilenceCut/Views/** - UI views (MainWindow, ProcessingView, DropZone)
**SilenceCut/Sources/SilenceCut/Services/** - Business logic (AutoEditorService, ProcessingManager)

## CLI Parameter Mapping

✅ The GUI application maps UI controls to auto-editor CLI parameters:

- **Threshold Slider** → `--edit audio:threshold=XdB`
- **Margin Input** → `--margin X.Xs`  
- **Export Format** → `--export premiere|resolve|final-cut-pro`
- **Speed Controls** → `--silent-speed X --video-speed X`

## Testing

- Nim tests in `auto-editor/tests/rationals.nim`
- Python test utilities in `auto-editor/tests/test.py`
- Use `auto-editor/example.mp4` for testing

## Export Formats

Supported timeline exports:
- **DaVinci Resolve**: `.xml`, `.fcpxml` 
- **Adobe Premiere Pro**: `.xml`
- **Final Cut Pro**: `.fcpxml`
- **ShotCut**: `.mlt`
- **Kdenlive**: `.kdenlive`
- **EDL**: `.edl` (universal)

## Current Development Status

✅ **Phase 1 (MVP) - COMPLETED**
- [x] Basic UI with file import
- [x] Threshold and margin controls
- [x] Integration with auto-editor CLI
- [x] Timeline export (all formats)
- [x] Progress indication
- [x] Error handling and success dialogs
- [x] Output directory selection
- [x] Async processing with timeout protection

🔄 **Phase 2 (Enhanced) - IN PROGRESS**
- [ ] Waveform visualization
- [ ] Preview functionality
- [ ] Advanced settings panel enhancements
- [ ] Preset system improvements
- [ ] Rendered file export option

📋 **Phase 3 (Polish) - PLANNED**
- [ ] Batch processing
- [ ] Keyboard shortcuts
- [ ] Help documentation
- [ ] Performance optimization
- [ ] App Store preparation

## Development Notes

- auto-editor is a mature, feature-complete CLI tool
- ✅ SilenceCut GUI application is now fully functional with core features
- See `docs/PRD.md` for complete specifications and `SILENCECUT_IMPLEMENTATION_PLAN.md` for detailed status
- Nim build system uses nimble with custom tasks in `ae.nimble`
- FFmpeg integration includes custom codec compilation for optimal performance
- Cross-platform support (macOS, Linux, Windows) with platform-specific binary distribution

## Recent Major Updates

**Latest Commit: 9cbe682** - "Fix app hanging and add output directory selection"
- Fixed critical app hanging issue during export processing
- Added proper success/error dialog system
- Implemented output directory selection in both UI views
- Enhanced async processing with timeout protection
- Thread-safe subprocess management