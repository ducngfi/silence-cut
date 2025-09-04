# Project Directory Structure

This document outlines the organization and purpose of directories and files in the video-auto-editor project.

## Root Directory

```
video-auto-editor/
├── auto-editor/          # Complete auto-editor CLI tool (submodule/copy)
├── docs/                 # Project documentation and specifications
├── CLAUDE.md            # Claude Code guidance file
└── PROJECT_STRUCTURE.md # This file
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

Contains the Product Requirements Document and specifications for the planned SilenceCut macOS GUI application.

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
3. **GUI Planning**: Reference `docs/PRD.md` for SilenceCut specifications
4. **Testing**: Use files in `auto-editor/tests/` and `example.mp4`
5. **Documentation**: Update `docs/` for project specifications

## File Types by Purpose

**Source Code:**
- `.nim` files: Core implementation in Nim language
- `.py` files: Python wrapper and utilities

**Configuration:**
- `.nimble`: Nim package configuration
- `.toml`: Python package configuration  
- `Makefile`: Build automation
- `package.json`: Node.js dependencies

**Documentation:**
- `.md` files: Markdown documentation
- `PRD.md`: Product requirements specification

**Resources:**
- `.mp4`: Sample media files for testing
- `patches/`: Source patches for dependencies

This structure separates the mature auto-editor CLI tool from the planned GUI application, making it clear which components are production-ready versus in development.