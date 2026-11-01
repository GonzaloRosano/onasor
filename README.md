<div align="center">

# Onasor

Download the installer, optionally check the SHA-256, done. Source code lives in private repos.

[Español](README.es.md) · [Releases](https://github.com/GonzaloRosano/onasor/releases) · [Privacy](PRIVACY.md)

</div>

## Onasor Launcher

Desktop launcher for the Aurelia modpack (Fabric). Windows, Linux, and macOS (Apple Silicon).

Source code (MIT): [`GonzaloRosano/onasor-launcher`](https://github.com/GonzaloRosano/onasor-launcher).

| OS | File |
| --- | --- |
| **Windows x64** | [setup.exe](https://github.com/GonzaloRosano/onasor/releases/latest) (Latest = Windows installer) |
| **Linux x64** | `onasor-launcher_*_amd64.AppImage` on the [same release](https://github.com/GonzaloRosano/onasor/releases/latest) |
| **macOS Apple Silicon** | `onasor-launcher_*_aarch64.dmg` on the [same release](https://github.com/GonzaloRosano/onasor/releases/latest) |

- Windows: run the setup (no admin). Self-updating.
- Linux: `chmod +x` the AppImage and run it.
- macOS: open the DMG. If Gatekeeper blocks: right-click → Open.
- Checksums: `SHA256SUMS` in the release.

### Windows: SmartScreen warning

Microsoft may show *“Windows protected your PC”* / *Unknown publisher* for new installers. This is not malware: the file comes from this repo and you can verify `SHA256SUMS`.

To install anyway:
1. On the blue screen, click **More info**.
2. Click **Run anyway**.

**Code signing:** Windows installers for Onasor Launcher use (or will use) Authenticode signing via [SignPath Foundation](https://signpath.org/) for the open-source project [`onasor-launcher`](https://github.com/GonzaloRosano/onasor-launcher). Policy: [CODE_SIGNING.md](https://github.com/GonzaloRosano/onasor-launcher/blob/master/docs/CODE_SIGNING.md).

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
