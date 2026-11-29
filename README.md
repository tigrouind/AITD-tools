> [!CAUTION]
> Some files in release archives may trigger false-positive antivirus warnings (such as Windows Defender), likely due to Win32 API calls like `ReadProcessMemory` and `WriteProcessMemory`.

## Requirements

- [.NET Desktop Runtime 9.0](https://dotnet.microsoft.com/en-us/download/dotnet/9.0) (Windows x64 on Windows 10 or newer). The runtime is enough unless you are building from source.

## Tools

| Tool | What it does | Scope / Compatibility |
| :--- | :--- | :--- |
| [LifeDISA](LifeDISA) | Disassembles `LIFE` scripts | *Alone in the Dark* 1–3, *Jack in the Dark*, *Time Gate* |
| [TrackDISA](TrackDISA) | Disassembles `TRACK` scripts | *Alone in the Dark* 1–3, *Jack in the Dark*, *Time Gate* |
| [PAKExtract](PAKExtract) | Extracts/builds `PAK` archives and exports backgrounds, masks, textures (PNG), and floors (SVG) | *Alone in the Dark* 1–3, *Jack in the Dark*, *Time Gate* |
| [VarsViewer](VarsViewer) | Views/edits `VARS` and `CVARS`, cache state, and actors/objects in real time | *Alone in the Dark 1* (CD-ROM, floppy, demo) |
| [MemoryViewer](MemoryViewer) | Views DOS memory in real time (one byte per pixel) with automatic VGA palette loading | Most DOS games (including non-AITD titles) |
| [MoviePlayer](MoviePlayer) | Records and plays back sessions for analysis while mimicking *DOSBox* compatibility | Compatible with all tools in this repository |