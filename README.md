<div align="center">

# Onasor

Public downloads and one-line installers. Source code lives in private repos.

[Español](README.es.md) · [Releases](https://github.com/GonzaloRosano/onasor/releases) · [Privacy](PRIVACY.md)

</div>

## Downloads

Binaries (`.exe` and friends) live in **Releases**, not in the git tree. The [Latest](https://github.com/GonzaloRosano/onasor/releases/latest) release is the Launcher installer.

| Tool | Windows (x64) | Other | Release |
| --- | --- | --- | --- |
| **Onasor Launcher** | [setup.exe](https://github.com/GonzaloRosano/onasor/releases/latest) | — | [`launcher-v*`](https://github.com/GonzaloRosano/onasor/releases?q=launcher-v&expanded=true) |
| **onasor-vps** | [amd64.exe](https://github.com/GonzaloRosano/onasor/releases/download/vps-v1.8.0/onasor-vps-windows-amd64.exe) | [arm64](https://github.com/GonzaloRosano/onasor/releases/download/vps-v1.8.0/onasor-vps-windows-arm64.exe) · [linux](https://github.com/GonzaloRosano/onasor/releases/download/vps-v1.8.0/onasor-vps-linux-amd64) · [mac](https://github.com/GonzaloRosano/onasor/releases/download/vps-v1.8.0/onasor-vps-darwin-arm64) | [`vps-v1.8.0`](https://github.com/GonzaloRosano/onasor/releases/tag/vps-v1.8.0) |
| **onasor-cli** | [amd64.exe](https://github.com/GonzaloRosano/onasor/releases/download/cli-v1.2.0/onasor-cli-windows-amd64.exe) | [arm64](https://github.com/GonzaloRosano/onasor/releases/download/cli-v1.2.0/onasor-cli-windows-arm64.exe) | [`cli-v1.2.0`](https://github.com/GonzaloRosano/onasor/releases/tag/cli-v1.2.0) |
| **onasor-ports** | [amd64.exe](https://github.com/GonzaloRosano/onasor/releases/download/ports-v1.2.0/onasor-ports-windows-amd64.exe) | [arm64](https://github.com/GonzaloRosano/onasor/releases/download/ports-v1.2.0/onasor-ports-windows-arm64.exe) · [linux](https://github.com/GonzaloRosano/onasor/releases/download/ports-v1.2.0/onasor-ports-linux-amd64) · [mac](https://github.com/GonzaloRosano/onasor/releases/download/ports-v1.2.0/onasor-ports-darwin-arm64) | [`ports-v1.2.0`](https://github.com/GonzaloRosano/onasor/releases/tag/ports-v1.2.0) |
| **onasor-mc** | [amd64.exe](https://github.com/GonzaloRosano/onasor/releases/download/mc-v1.0.0/onasor-mc-windows-amd64.exe) | [arm64](https://github.com/GonzaloRosano/onasor/releases/download/mc-v1.0.0/onasor-mc-windows-arm64.exe) · [linux](https://github.com/GonzaloRosano/onasor/releases/download/mc-v1.0.0/onasor-mc-linux-amd64) · [mac](https://github.com/GonzaloRosano/onasor/releases/download/mc-v1.0.0/onasor-mc-darwin-arm64) | [`mc-v1.0.0`](https://github.com/GonzaloRosano/onasor/releases/tag/mc-v1.0.0) |
| **onasor-claude** | [amd64.exe](https://github.com/GonzaloRosano/onasor/releases/download/claude-v1.2.1/onasor-claude-windows-amd64.exe) | [arm64](https://github.com/GonzaloRosano/onasor/releases/download/claude-v1.2.1/onasor-claude-windows-arm64.exe) · [linux](https://github.com/GonzaloRosano/onasor/releases/download/claude-v1.2.1/onasor-claude-linux-amd64) · [mac](https://github.com/GonzaloRosano/onasor/releases/download/claude-v1.2.1/onasor-claude-darwin-arm64) | [`claude-v1.2.1`](https://github.com/GonzaloRosano/onasor/releases/tag/claude-v1.2.1) |

Every release ships a `SHA256SUMS` file for verification.

## One-line install

No GitHub account, no admin. To update, run the same command again.

### Desktop

**Onasor Launcher** — unofficial Minecraft launcher for the Aurelia modpack (Fabric). Microsoft sign-in; self-updating.

```powershell
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/launcher.ps1 | iex
```

### Terminal (Windows)

```powershell
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/vps.ps1 | iex
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/cli.ps1 | iex
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/ports.ps1 | iex
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/mc.ps1 | iex
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/claude.ps1 | iex
```

`onasor-vps` needs the Windows OpenSSH Client (`onasor-vps doctor` checks it).

### Terminal (Linux / macOS Apple Silicon)

```sh
curl -fsSL https://raw.githubusercontent.com/GonzaloRosano/onasor/main/ports.sh | sh
curl -fsSL https://raw.githubusercontent.com/GonzaloRosano/onasor/main/mc.sh | sh
curl -fsSL https://raw.githubusercontent.com/GonzaloRosano/onasor/main/claude.sh | sh
```

## How installers work

1. Fetch the latest release for that tool (`vps-v*`, `cli-v*`, `ports-v*`, `mc-v*`, `claude-v*`, `launcher-v*`).
2. Download the binary / setup for your arch.
3. Verify SHA-256 against `SHA256SUMS` in the same release.
4. Install to your user folder and (CLI tools) add it to PATH.

Options on Windows:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/vps.ps1))) -Version v1.4.0 -Dir C:\tools -NoPath
```

On Unix, set `VERSION` or `DIR` before piping to `sh`.

## Layout

| Path | Role |
| --- | --- |
| `*.ps1` / `*.sh` | Public installers (stable URLs — do not rename) |
| `tools.json` | Machine-readable catalog of tools and tag prefixes |
| `PRIVACY.md` | Onasor Launcher privacy policy |
| [Releases](https://github.com/GonzaloRosano/onasor/releases) | **The `.exe` / binaries** + `SHA256SUMS`; also `packs` (modpacks) and `launcher-latest` (auto-update feed, not the installer) |

## Uninstall

- CLI tools: delete `%LOCALAPPDATA%\Programs\<tool>` (or the Unix install dir) and remove it from PATH.
- Launcher: uninstall from Windows Settings, or delete `%LOCALAPPDATA%\Onasor Launcher`.
