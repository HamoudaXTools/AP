# HX IOS TOOL

**HX IOS TOOL — Hamouda XTools Edition** is a branded fork of the open-source Obsidia project, a desktop tool for managing, downloading, and restoring Apple iPhone and iPad firmware.

This fork updates the product identity, application icon, Windows metadata, and visual theme. The original device communication and firmware workflows are retained.

> **Attribution:** This project is based on [Obsidia](https://github.com/LinzN/obsidia) by Niklas Linz / MirraNET and retains its MIT license. See [LICENSE](LICENSE) for the original license terms. HX IOS TOOL is an independent branded fork and is not affiliated with or endorsed by Apple.

## Features

- Detect iPhone and iPad devices in Normal, Recovery, and DFU modes
- Browse device-compatible firmware and check Apple's signing status
- Download IPSW files with progress, resume, and checksum verification
- Restore firmware or update while keeping user data where supported
- Import a local IPSW file
- DFU and Recovery guides
- Device diagnostics, backups, apps, media, and live device logs
- Windows Apple Mobile Device driver support

## Branding

- Product name: **HX IOS TOOL**
- Publisher identity: **Hamouda XTools**
- Palette: charcoal / midnight blue, electric blue, cyan, and metallic silver
- App emblem: HX eagle shield

## Build from source

Install the stable Rust toolchain, then run:

```bash
cargo build --release
```

The executable is generated under `target/release/` (Windows: `hx-ios-tool.exe`; Linux/macOS: `hx-ios-tool`).

## Firmware notes

Apple controls which firmware versions can be installed. Standard restore workflows require Apple-signed firmware. This tool does not bypass Activation Lock, carrier locks, or Apple's signing requirements.

## Update feed

Automatic self-update checks are disabled in this fork until a dedicated HX IOS TOOL release feed is configured. This prevents the branded build from attempting to install upstream Obsidia releases.

## Original project and license

- Original project: https://github.com/LinzN/obsidia
- Original author / copyright holders: see the source files and LICENSE
- Original license: MIT

This fork changes branding and presentation only; it does not claim authorship of the underlying Obsidia implementation.
