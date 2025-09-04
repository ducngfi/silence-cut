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

**Planned SilenceCut GUI:**
- Native MacOS application (SwiftUI/AppKit planned)
- Wraps auto-editor CLI with user-friendly interface
- Core functionality: drag-and-drop video files, adjust silence detection parameters, export timeline files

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

## CLI Parameter Mapping

The GUI application will need to map UI controls to auto-editor CLI parameters:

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

## Development Notes

- auto-editor is a mature, feature-complete CLI tool
- The GUI application (SilenceCut) is in planning phase - see `docs/PRD.md` for complete specifications
- Nim build system uses nimble with custom tasks in `ae.nimble`
- FFmpeg integration includes custom codec compilation for optimal performance
- Cross-platform support (macOS, Linux, Windows) with platform-specific binary distribution