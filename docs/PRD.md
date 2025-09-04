# Product Requirements Document (PRD)
## SilenceCut - MacOS Silence Removal Application

### Based on auto-editor engine
### Version 1.0 (Simplified)
### Date: September 2025

---

## 1. Executive Summary

**SilenceCut** is a native MacOS application that provides a graphical interface for the auto-editor engine, enabling users to automatically remove silence from audio and video files and export timeline files compatible with DaVinci Resolve, Adobe Premiere Pro, and Final Cut Pro.

### 1.1 Core Value Proposition
- Simple, focused tool for silence removal
- Professional timeline export without re-encoding
- Fine-tuned control over audio detection parameters
- Native MacOS interface for command-line tool

---

## 2. Target Users

### Primary Users
- **Video Editors**: Need to quickly remove silence from raw footage
- **Podcasters**: Want to eliminate dead air from recordings
- **Content Creators**: Looking to speed up their editing workflow

### User Requirements
- Basic understanding of video editing concepts
- MacOS 12.0 or later
- Access to DaVinci Resolve, Premiere Pro, or Final Cut Pro

---

## 3. Core Features

### 3.1 File Input/Output

#### Supported Input
- **Local Files Only**: Drag & drop or file browser
- **Video Formats**: MP4, MOV, MKV, AVI, WEBM
- **Audio Formats**: WAV, MP3, M4A, AAC, FLAC

#### Export Options
- **Timeline Files**:
  - DaVinci Resolve (.fcpxml, .xml)
  - Adobe Premiere Pro (.xml)
  - Final Cut Pro (.fcpxml)
  - Universal EDL (.edl)
- **Rendered Media**: Processed video/audio file (optional)

### 3.2 Silence Detection Settings

#### Primary Audio Controls
These are the main settings users will adjust:

| Parameter | Range | Default | Description |
|-----------|-------|---------|-------------|
| **Threshold** | -80dB to -10dB | -30dB | Audio level below which content is considered silent |
| **Margin** | 0 to 5000ms | 200ms | Buffer time added around detected speech |

#### Speed Controls
| Parameter | Range | Default | Description |
|-----------|-------|---------|-------------|
| **Silent Speed** | 0x to 99x | 0x | Speed multiplier for silent sections (0 = remove) |
| **Video Speed** | 0.1x to 99x | 1x | Speed multiplier for loud sections |

### 3.3 Advanced Settings

#### Editing Options
- **Edit Method**: Expression that determines edit decisions (default: auto)
- **Cut-out Ranges**: Manually specify timecode ranges to remove
- **Add-in Ranges**: Force inclusion of specific timecode ranges
- **Custom Speed Ranges**: Set arbitrary speed for specific sections

#### Timeline Settings
- **Frame Rate**: 23.976, 24, 25, 29.97, 30, 50, 59.94, 60 fps
- **Resolution**: Width × Height (default: source resolution)
- **Sample Rate**: 44100, 48000 Hz

#### Rendering Options (when exporting media file)
- **Video Codec**: H.264, H.265, ProRes
- **Audio Codec**: AAC, MP3, PCM
- **Video Bitrate**: Auto or manual
- **Audio Bitrate**: Auto or manual
- **Scale Factor**: 0.25x to 2x

---

## 4. User Interface Design

### 4.1 Simplified Main Window

```
┌─────────────────────────────────────────────────────────┐
│  SilenceCut                                   [─][□][×] │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  ┌─────────────────────────────────────────────────┐  │
│  │                                                 │  │
│  │     Drag video or audio file here              │  │
│  │              or click to browse                 │  │
│  │                                                 │  │
│  │                    📁                           │  │
│  │                                                 │  │
│  └─────────────────────────────────────────────────┘  │
│                                                         │
│  ╔═══════════════════════════════════════════════╗    │
│  ║ Audio Detection Settings                      ║    │
│  ╟───────────────────────────────────────────────╢    │
│  ║ Threshold:  [-30 dB]  [═══════○═══════════]  ║    │
│  ║ Margin:     [200 ms]  [════○══════════════]  ║    │
│  ║                                               ║    │
│  ║ □ Preview changes before export               ║    │
│  ╚═══════════════════════════════════════════════╝    │
│                                                         │
│  Export Format:                                        │
│  [DaVinci Resolve (.fcpxml) ▼]                        │
│                                                         │
│  [🔧 Advanced Settings]  [Preview]  [Export Timeline]  │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

### 4.2 Processing View (After File Load)

```
┌─────────────────────────────────────────────────────────┐
│  SilenceCut - video_file.mp4                 [─][□][×] │
├─────────────────────────────────────────────────────────┤
│  ┌─────────────────────────────────────────────────┐  │
│  │ Waveform Visualization                          │  │
│  │ ▬▬▬█████▬▬▬▬█████████▬▬▬███▬▬▬█████▬▬▬▬▬    │  │
│  │ Green = Keep | Red = Remove | Yellow = Margin   │  │
│  └─────────────────────────────────────────────────┘  │
│                                                         │
│  ┌─────────────────┬────────────────────────────┐    │
│  │ Detection       │ Statistics                  │    │
│  ├─────────────────┼────────────────────────────┤    │
│  │ Threshold: -30dB│ Original:     10:34        │    │
│  │ [═══════○══════]│ After edit:   08:12        │    │
│  │                 │ Removed:      02:22 (22%)  │    │
│  │ Margin: 200ms   │ Cuts made:    47           │    │
│  │ [════○═════════]│                            │    │
│  │                 │                            │    │
│  │ Silent Speed: 0x│                            │    │
│  │ Video Speed: 1x │                            │    │
│  └─────────────────┴────────────────────────────┤    │
│                                                         │
│  Export Options:                                       │
│  Format: [DaVinci Resolve (.fcpxml) ▼]                │
│  □ Also export rendered video file                     │
│                                                         │
│  [Cancel] [Advanced] [Preview in Player] [Export]     │
└─────────────────────────────────────────────────────────┘
```

### 4.3 Advanced Settings Panel

```
┌─────────────────────────────────────────────────────┐
│  Advanced Settings                          [Done] │
├─────────────────────────────────────────────────────┤
│  ┌──────────────────────────────────────────────┐  │
│  │ Tabs: [Audio] [Speed] [Timeline] [Rendering] │  │
│  ├──────────────────────────────────────────────┤  │
│  │ Audio Detection:                             │  │
│  │                                               │  │
│  │ Edit Method: [auto (default) ▼]              │  │
│  │                                               │  │
│  │ Advanced Ranges:                             │  │
│  │ Cut-out: [Add Range...]                      │  │
│  │ Add-in:  [Add Range...]                      │  │
│  │                                               │  │
│  │ Audio Processing:                             │  │
│  │ □ Mix audio streams                          │  │
│  │ □ Normalize audio                            │  │
│  │ Audio Layout: [Stereo ▼]                     │  │
│  └──────────────────────────────────────────────┘  │
│                                                     │
│  [Reset to Defaults]            [Cancel] [Apply]   │
└─────────────────────────────────────────────────────┘
```

---

## 5. Functional Specifications

### 5.1 Workflow

#### Basic Workflow
1. **Import**: User drags file or clicks to browse
2. **Analyze**: Auto-editor analyzes audio for silence
3. **Preview**: Show statistics and optional preview
4. **Export**: Generate timeline file for NLE

#### Advanced Workflow
1. Import file
2. Adjust threshold and margin with real-time preview
3. Set custom ranges if needed
4. Configure export format and options
5. Export timeline and/or rendered file

### 5.2 Preview Functionality
- Show before/after statistics
- Visual waveform with cut regions marked
- Optional playback of edited result (using temp file)
- A/B comparison capability

### 5.3 Export Behavior

#### Timeline Export (Primary)
- Generate XML/FCPXML/EDL file
- No re-encoding required
- Preserve original media references
- Include edit decisions and timing

#### Media Export (Optional)
- Re-encode video with cuts applied
- Apply speed changes
- Preserve quality settings
- Show encoding progress

---

## 6. Technical Implementation

### 6.1 Architecture

```
┌────────────────────────────────────┐
│     MacOS GUI (SwiftUI/AppKit)    │
├────────────────────────────────────┤
│      Controller Layer (Swift)      │
├────────────────────────────────────┤
│   auto-editor CLI (Python/FFmpeg)  │
├────────────────────────────────────┤
│        System Resources            │
└────────────────────────────────────┘
```

### 6.2 Integration with auto-editor

The app will wrap the auto-editor command-line tool:

```bash
# Example command generation
auto-editor input.mp4 \
  --edit audio:threshold=-30,margin=0.2s \
  --export premiere \
  --output timeline.xml \
  --silent-speed 0 \
  --video-speed 1
```

### 6.3 Key Components

- **GUI Layer**: Native MacOS interface
- **Process Manager**: Handles auto-editor subprocess
- **Settings Manager**: Maps UI controls to CLI parameters
- **Progress Monitor**: Parses auto-editor output for progress
- **File Manager**: Handles temp files and exports

---

## 7. Settings Mapping

### 7.1 UI Control to CLI Parameter

| UI Control | CLI Parameter | Format |
|------------|--------------|--------|
| Threshold Slider | `--edit audio:threshold=X` | `-80` to `-10` |
| Margin Input | `--edit audio:margin=Xs` | `0.0s` to `5.0s` |
| Silent Speed | `--silent-speed X` | `0` to `99` |
| Video Speed | `--video-speed X` | `0.1` to `99` |
| Export Format | `--export FORMAT` | `premiere`, `resolve`, `final-cut-pro` |
| Frame Rate | `--frame-rate X` | `24`, `30`, etc. |
| Resolution | `--resolution W,H` | `1920,1080` |
| Video Codec | `--video-codec X` | `h264`, `h265`, etc. |
| Audio Codec | `--audio-codec X` | `aac`, `mp3`, etc. |

### 7.2 Preset Configurations

**Built-in Presets**:

| Preset | Threshold | Margin | Description |
|--------|-----------|--------|-------------|
| Podcast | -30dB | 0.2s | Optimized for speech |
| Lecture | -35dB | 0.5s | Conservative cutting |
| Music | -40dB | 0.3s | Preserve quiet passages |
| Aggressive | -25dB | 0.1s | Maximum silence removal |
| Conservative | -40dB | 0.5s | Minimal cutting |

---

## 8. Performance Requirements

### 8.1 System Requirements
- **OS**: macOS 12.0 (Monterey) or later
- **Processor**: Apple Silicon or Intel (64-bit)
- **Memory**: 4GB RAM minimum, 8GB recommended
- **Storage**: 200MB for app + temp space for processing
- **Dependencies**: Python 3.8+, FFmpeg (bundled)

### 8.2 Performance Targets
- **Analysis Speed**: ≥2x real-time for 1080p
- **Export Speed**: <5 seconds for timeline files
- **Memory Usage**: <2GB for 1-hour video
- **Response Time**: <100ms for UI interactions

---

## 9. Error Handling

### 9.1 Common Error Scenarios

| Error | User Message | Recovery |
|-------|--------------|----------|
| Unsupported format | "This file format is not supported" | Show supported formats |
| No audio track | "No audio track found in file" | Cannot process |
| Write permission | "Cannot write to export location" | Choose different location |
| Process crash | "Processing failed unexpectedly" | Offer to retry with safe settings |
| Insufficient space | "Not enough disk space" | Show space requirements |

### 9.2 Validation
- Pre-flight checks before processing
- Validate export path accessibility
- Check available disk space
- Verify auto-editor installation

---

## 10. Development Phases

### Phase 1: MVP (6 weeks)
- [x] Basic UI with file import
- [x] Threshold and margin controls
- [x] Integration with auto-editor CLI
- [x] Timeline export (single format)
- [x] Progress indication
- [x] Basic error handling

### Phase 2: Enhanced (4 weeks)
- [ ] All timeline export formats
- [ ] Waveform visualization
- [ ] Preview functionality
- [ ] Advanced settings panel
- [ ] Preset system
- [ ] Rendered file export option

### Phase 3: Polish (2 weeks)
- [ ] Batch processing
- [ ] Keyboard shortcuts
- [ ] Help documentation
- [ ] Performance optimization
- [ ] App Store preparation

---

## 11. User Documentation

### 11.1 Required Documentation
- Quick start guide (1-page)
- NLE import guides:
  - Importing to DaVinci Resolve
  - Importing to Premiere Pro
  - Importing to Final Cut Pro
- Troubleshooting FAQ
- Keyboard shortcuts reference

### 11.2 In-App Help
- Tooltips for all controls
- Link to online documentation
- Sample file for testing
- Video tutorial (optional)

---

## 12. Success Metrics

### 12.1 Key Metrics
- **Processing Success Rate**: >95%
- **Export Success Rate**: >99%
- **Average Processing Time**: <50% of video duration
- **User Satisfaction**: >4.0 stars
- **Daily Active Users**: Track growth
- **Feature Adoption**: Track advanced settings usage

### 12.2 Analytics Events (Anonymous)
- App launch
- File processed (type, duration, success)
- Export format used
- Settings changed from default
- Errors encountered

---

## 13. Appendix: Complete CLI Mapping

### Available auto-editor Options

| Category | Option | UI Implementation |
|----------|--------|-------------------|
| **Editing** | `--margin` | Slider (0-5000ms) |
| | `--edit` | Advanced panel |
| | `--export` | Dropdown menu |
| | `--output` | File save dialog |
| | `--silent-speed` | Number input |
| | `--video-speed` | Number input |
| | `--cut-out` | Range picker |
| | `--add-in` | Range picker |
| **Timeline** | `--frame-rate` | Dropdown |
| | `--sample-rate` | Dropdown |
| | `--resolution` | Width/Height inputs |
| **Video** | `--video-codec` | Dropdown |
| | `--video-bitrate` | Input or Auto |
| | `--scale` | Scale slider |
| **Audio** | `--audio-codec` | Dropdown |
| | `--audio-bitrate` | Input or Auto |
| | `--audio-normalize` | Checkbox |
| | `--mix-audio-streams` | Checkbox |
| **Display** | `--progress` | Internal use |
| | `--preview` | Preview button |

---

## Document Control

- **Version**: 1.0 (Simplified)
- **Last Updated**: September 2025
- **Status**: Ready for Development
- **Scope**: MacOS GUI for auto-editor
