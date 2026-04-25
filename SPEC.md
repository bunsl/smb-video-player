# SMB Video Player for Android — Specification

## 1. Project Overview

**Project Name**: VoidPlayer (虚空播放器)
**Type**: Android TV Box Application
**Core Functionality**: A network SMB video player that browses and plays video files from LAN Samba servers with a TV-optimized UI.

## 2. Technology Stack & Choices

| Category | Choice | Rationale |
|---|---|---|
| Language | Kotlin | Modern Android standard |
| Min SDK | API 21 (Android 5.0) | Broad TV box compatibility |
| Target SDK | API 34 | Latest stable |
| UI Framework | Jetpack Compose (TV) | Declarative, D-pad native |
| Architecture | MVVM + Clean Architecture | Separation of concerns |
| DI | Hilt | Standard Android DI |
| Async | Kotlin Coroutines + Flow | Reactive data |
| SMB Client | jcifs-ng | Mature, actively maintained |
| Video Player | Media3 ExoPlayer | Best codec coverage, hardware decode |
| Navigation | Compose Navigation | Single Activity, TV friendly |
| Storage | Room | Server/bookmark persistence |

## 3. Feature List

### Network / SMB
- Auto-discover SMB servers on LAN via broadcast/NTLM
- Manual server entry (IP/hostname, port, share path)
- Username/password authentication (including workgroup)
- Save & edit multiple server configurations
- Anonymous (guest) access support

### File Browser
- Tree-view directory listing from SMB share
- Folder → nested expansion; video files at leaves
- Show video file metadata (name, size, duration if available)
- Sort: by name, by size, by modified date
- Filter: show all / video only

### Video Player
- Hardware-accelerated playback via Media3
- Codec prioritization: HEVC > H.264 > others
- Adaptive bitrate / resolution selection
- Playback speed: 0.5×, 0.75×, 1.0×, 1.25×, 1.5×, 2.0×, 3.0×
- Play/Pause, Seek, Fast-forward/Rewind (10s/30s)
- Resume from last position
- Auto-advance to next file in folder
- Subtitle rendering (SRT, SSA/ASS, embedded)

### TV Box Optimization
- Full D-pad navigation (Up/Down/Left/Right/OK/Back)
- Large touch targets (min 48dp, preferred 64dp)
- High-contrast focus indicators
- Large fonts (title ≥ 24sp, body ≥ 18sp)
- Hide system bars during playback
- Screen timeout management during playback

### Settings & Persistence
- Server bookmark management
- Default playback speed preference
- Playback history / last position
- Theme: dark (default), system-follow

## 4. UI/UX Design Direction

### Visual Style
- **Dark cinema theme** — near-black (#0D0D0F) background, deep blue accent (#1E40AF)
- Material Design 3 components, custom dark palette
- Card-based layout for servers and files
- Poster-thumbnail grid for files (when thumbnails available)

### Color Scheme
| Role | Light Mode | Dark Mode (Default) |
|---|---|---|
| Background | #FFFFFF | #0D0D0F |
| Surface | #F5F5F5 | #1A1A1E |
| Primary | #1976D2 | #3B82F6 |
| Accent | #42A5F5 | #60A5FA |
| On-Surface | #1F1F1F | #E5E7EB |
| Error | #D32F2F | #EF4444 |

### Layout
- **Single-Activity, Navigation-based screens**
- Bottom navigation (4 items): Home / Servers / History / Settings
- Home: horizontal server list + recent files
- Browser: vertical list + breadcrumb path bar
- Player: fullscreen immersive with overlay controls

### Navigation Flow
```
Home ──┬── Server List ── Browse ── Player
       └── History ─────── Player
Settings
```