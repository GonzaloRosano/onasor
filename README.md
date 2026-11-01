<div align="center">

# Onasor

Public downloads and one-line installers. Source code lives in private repos.

[Español](README.es.md) · [Releases](https://github.com/GonzaloRosano/onasor/releases) · [Privacy](PRIVACY.md)

</div>

## Install

Copy the command for the tool you want. No GitHub account, no admin. To update, run it again.

### Desktop

**Onasor Launcher** — unofficial Minecraft launcher for the Aurelia modpack (Fabric). Signs in with Microsoft; updates itself.

```powershell
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/launcher.ps1 | iex
```

### Terminal (Windows)

| Tool | What it does | Install |
| --- | --- | --- |
| **onasor-vps** | SSH servers, tabs, tunnels, keys | `irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/vps.ps1 \| iex` |
| **onasor-cli** | PC management from the terminal | `irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/cli.ps1 \| iex` |
| **onasor-ports** | Ports, processes, firewall | `irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/ports.ps1 \| iex` |
| **onasor-mc** | Minecraft launcher (CLI) | `irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/mc.ps1 \| iex` |
| **onasor-claude** | Claude Code launcher / dashboard | `irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/claude.ps1 \| iex` |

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
| [Releases](https://github.com/GonzaloRosano/onasor/releases) | Binaries + `SHA256SUMS`; also `packs` (modpacks) and `launcher-latest` (auto-update feed) |

## Uninstall

- CLI tools: delete `%LOCALAPPDATA%\Programs\<tool>` (or the Unix install dir) and remove it from PATH.
- Launcher: uninstall from Windows Settings, or delete `%LOCALAPPDATA%\Onasor Launcher`.
