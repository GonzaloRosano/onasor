<div align="center">

# Onasor

Download the installer, optionally check the SHA-256, done. Source code lives in private repos.

[Español](README.es.md) · [Releases](https://github.com/GonzaloRosano/onasor/releases) · [Privacy](PRIVACY.md)

</div>

## Download

Installers are in [Releases](https://github.com/GonzaloRosano/onasor/releases). The repo **Latest** button is the Launcher setup.

| Tool | What it is | Windows x64 | More files |
| --- | --- | --- | --- |
| **Onasor Launcher** | Minecraft + Aurelia modpack (desktop) | [Download setup](https://github.com/GonzaloRosano/onasor/releases/latest/download/onasor-launcher_0.1.0_x64-setup.exe) | [release](https://github.com/GonzaloRosano/onasor/releases/latest) |
| **onasor-vps** | SSH server manager | [Download .exe](https://github.com/GonzaloRosano/onasor/releases/download/vps-v1.8.0/onasor-vps-windows-amd64.exe) | [vps-v1.8.0](https://github.com/GonzaloRosano/onasor/releases/tag/vps-v1.8.0) |
| **onasor-cli** | PC management | [Download .exe](https://github.com/GonzaloRosano/onasor/releases/download/cli-v1.2.0/onasor-cli-windows-amd64.exe) | [cli-v1.2.0](https://github.com/GonzaloRosano/onasor/releases/tag/cli-v1.2.0) |
| **onasor-ports** | Ports and firewall | [Download .exe](https://github.com/GonzaloRosano/onasor/releases/download/ports-v1.2.0/onasor-ports-windows-amd64.exe) | [ports-v1.2.0](https://github.com/GonzaloRosano/onasor/releases/tag/ports-v1.2.0) |
| **onasor-mc** | Minecraft in the terminal | [Download .exe](https://github.com/GonzaloRosano/onasor/releases/download/mc-v1.0.0/onasor-mc-windows-amd64.exe) | [mc-v1.0.0](https://github.com/GonzaloRosano/onasor/releases/tag/mc-v1.0.0) |
| **onasor-claude** | Claude Code dashboard | [Download .exe](https://github.com/GonzaloRosano/onasor/releases/download/claude-v1.2.1/onasor-claude-windows-amd64.exe) | [claude-v1.2.1](https://github.com/GonzaloRosano/onasor/releases/tag/claude-v1.2.1) |

Each release includes **SHA256SUMS** so you can verify the file:

```powershell
Get-FileHash .\onasor-vps-windows-amd64.exe -Algorithm SHA256
```

Match that hash to the line with the same filename in `SHA256SUMS`.

### After download

- **Launcher:** run the `setup.exe` (per-user install, no admin). It updates itself.
- **CLI tools:** put the `.exe` somewhere (e.g. `%LOCALAPPDATA%\Programs\<tool>\`) and add that folder to your user PATH, or call it by full path.

ARM64, Linux, and macOS (Apple Silicon) builds are on the same release when published.

## Trust

- Binaries are published on this public repo (`GonzaloRosano/onasor`) as Release assets with checksums.
- The Launcher signs updates (minisign); a bad signature is refused.
- You do not need to pipe remote scripts into PowerShell to install.

## Advanced: one-line installer

Same download + SHA-256 check + PATH setup, automated:

```powershell
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/launcher.ps1 | iex
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/vps.ps1 | iex
# ... cli / ports / mc / claude the same way
```

On Linux/macOS: `ports.sh`, `mc.sh`, `claude.sh` via `curl … | sh`.

## Privacy / uninstall

Launcher policy: [PRIVACY.md](PRIVACY.md).

- CLI: delete the `.exe` folder and remove it from PATH.
- Launcher: uninstall from Windows Settings, or delete `%LOCALAPPDATA%\Onasor Launcher`.
