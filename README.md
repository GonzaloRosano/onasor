<div align="center">

<img src="docs/banner.png" alt="Onasor" width="100%">

Download the installer, optionally check the SHA-256, done. Most tool sources are private; the launcher is [open source](https://github.com/GonzaloRosano/onasor-launcher).

[Español](README.es.md) · [Releases](https://github.com/GonzaloRosano/onasor/releases) · [Privacy](PRIVACY.md)

</div>

## Onasor Launcher 0.2.0

Desktop launcher for the Aurelia modpack (Fabric).

Source (MIT): [`GonzaloRosano/onasor-launcher`](https://github.com/GonzaloRosano/onasor-launcher).

| OS | Download |
| --- | --- |
| **Windows x64** | [onasor-launcher_0.2.0_x64-setup.exe](https://github.com/GonzaloRosano/onasor/releases/download/launcher-v0.2.0/onasor-launcher_0.2.0_x64-setup.exe) |
| **Linux x64** | [onasor-launcher_0.2.0_amd64.AppImage](https://github.com/GonzaloRosano/onasor/releases/download/launcher-v0.2.0/onasor-launcher_0.2.0_amd64.AppImage) |
| **macOS Apple Silicon** | [onasor-launcher_0.2.0_aarch64.dmg](https://github.com/GonzaloRosano/onasor/releases/download/launcher-v0.2.0/onasor-launcher_0.2.0_aarch64.dmg) |
| Checksums | [SHA256SUMS](https://github.com/GonzaloRosano/onasor/releases/download/launcher-v0.2.0/SHA256SUMS) |
| All files | [Release launcher-v0.2.0](https://github.com/GonzaloRosano/onasor/releases/tag/launcher-v0.2.0) |

- **Windows:** run the setup (no admin). If SmartScreen appears: **More info → Run anyway**.
- **Linux:** `chmod +x` the AppImage and run it.
- **macOS:** open the DMG. If Gatekeeper blocks: right-click → Open.

**Code signing:** Windows installers use (or will use) Authenticode via [SignPath Foundation](https://signpath.org/). Policy: [CODE_SIGNING.md](https://github.com/GonzaloRosano/onasor-launcher/blob/master/docs/CODE_SIGNING.md).

## Other tools (CLI)

| Tool | What it is | Windows x64 | More files |
| --- | --- | --- | --- |
| **onasor-vps** | SSH servers | [Download .exe](https://github.com/GonzaloRosano/onasor/releases/download/vps-v1.8.0/onasor-vps-windows-amd64.exe) | [vps-v1.8.0](https://github.com/GonzaloRosano/onasor/releases/tag/vps-v1.8.0) |
| **onasor-cli** | PC management | [Download .exe](https://github.com/GonzaloRosano/onasor/releases/download/cli-v1.2.0/onasor-cli-windows-amd64.exe) | [cli-v1.2.0](https://github.com/GonzaloRosano/onasor/releases/tag/cli-v1.2.0) |
| **onasor-ports** | Ports and firewall | [Download .exe](https://github.com/GonzaloRosano/onasor/releases/download/ports-v1.2.0/onasor-ports-windows-amd64.exe) | [ports-v1.2.0](https://github.com/GonzaloRosano/onasor/releases/tag/ports-v1.2.0) |
| **onasor-mc** | Minecraft CLI | [Download .exe](https://github.com/GonzaloRosano/onasor/releases/download/mc-v1.0.0/onasor-mc-windows-amd64.exe) | [mc-v1.0.0](https://github.com/GonzaloRosano/onasor/releases/tag/mc-v1.0.0) |
| **onasor-claude** | Claude Code dashboard | [Download .exe](https://github.com/GonzaloRosano/onasor/releases/download/claude-v1.2.1/onasor-claude-windows-amd64.exe) | [claude-v1.2.1](https://github.com/GonzaloRosano/onasor/releases/tag/claude-v1.2.1) |

Each release includes **SHA256SUMS**.

### After downloading a CLI

Put the `.exe` somewhere (e.g. `%LOCALAPPDATA%\Programs\<tool>\`) and add that folder to your user PATH.

## Trust

- Binaries on this repo’s Releases, with checksums.
- Launcher updates are minisign-verified.
- You do not need to pipe scripts into PowerShell to install.

## Advanced: one-line installer (Windows)

```powershell
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/launcher.ps1 | iex
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/vps.ps1 | iex
```

For CLI on Linux/macOS: `ports.sh`, `mc.sh`, `claude.sh` via `curl … | sh`.

## Privacy / uninstall

Launcher policy: [PRIVACY.md](PRIVACY.md).

- CLI: delete the `.exe` folder and remove it from PATH.
- Launcher: uninstall via the OS, or delete the app data folder.
