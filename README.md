<div align="center">

<h1>Onasor</h1>

<p>Terminal tools for Windows and Linux, installed with a single command.</p>

<p>
  <img alt="PowerShell" src="https://img.shields.io/badge/installer-PowerShell-5391FE?logo=powershell&logoColor=white">
  <img alt="POSIX sh" src="https://img.shields.io/badge/installer-POSIX%20sh-4EAA25?logo=gnubash&logoColor=white">
  <img alt="Platforms" src="https://img.shields.io/badge/platform-Windows%20%7C%20Linux-informational">
  <img alt="Checksum" src="https://img.shields.io/badge/checksum-SHA--256-success">
  <a href="https://github.com/GonzaloRosano/onasor/releases"><img alt="Releases" src="https://img.shields.io/github/v/release/GonzaloRosano/onasor?label=latest%20release"></a>
</p>

<p><a href="README.es.md">Leer en español</a></p>

</div>

## 📖 About

This repository hosts the public downloads of the Onasor terminal tools. Each tool installs with one command, with no GitHub account and no administrator rights. The installers in this repository download the prebuilt binary from the matching [release](https://github.com/GonzaloRosano/onasor/releases) and verify it before installing. The tools' source code is not published here.

## ✨ Features

### onasor-vps

SSH server manager: lists your servers with their status and opens ssh, sftp and tunnel sessions in tabs. It also runs remote commands and manages keys.

```powershell
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/vps.ps1 | iex
```

Requires the Windows OpenSSH client (Settings › System › Optional features › OpenSSH Client). `onasor-vps doctor` checks that everything is in place.

### onasor-cli

PC management from the terminal: system monitor, disk usage, temporary files and duplicates, programs, startup and services, automations, and a map with world clocks.

```powershell
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/cli.ps1 | iex
```

### onasor-ports

Ports, processes and firewall: shows what listens on each port and whether the firewall lets it through. It can end the process that holds a port and open or close ports in Windows Firewall, ufw or firewalld.

```powershell
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/ports.ps1 | iex
```

On Linux (installs to `/usr/local/bin` with sudo, or to `~/.local/bin`):

```sh
curl -fsSL https://raw.githubusercontent.com/GonzaloRosano/onasor/main/ports.sh | sh
```

### onasor-mc

Terminal Minecraft launcher: separate instances, vanilla, Fabric, Forge and NeoForge, Modrinth mods and modpacks, and the right Java for each version, downloaded automatically. Signing in uses a Microsoft account.

```powershell
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/mc.ps1 | iex
```

On Linux:

```sh
curl -fsSL https://raw.githubusercontent.com/GonzaloRosano/onasor/main/mc.sh | sh
```

### onasor-claude

Launcher and dashboard for Claude Code: projects and sessions to resume with one click, 5-hour and 7-day quota, where tokens go, memory (auto-memory and engram) and settings (model, plugins, skills).

```powershell
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/claude.ps1 | iex
```

On Linux:

```sh
curl -fsSL https://raw.githubusercontent.com/GonzaloRosano/onasor/main/claude.sh | sh
```

### Onasor Launcher (in development)

Unofficial, free launcher for Minecraft: Java Edition, built to install and update the Aurelia modpack (Fabric) and join its server without opening the vanilla launcher. It signs in with your Microsoft account (device code flow); the token is stored encrypted on your computer and never leaves it. Not affiliated with Mojang or Microsoft. Not available yet. See the [privacy policy](PRIVACY.md).

## 🧰 Stack

| Component | Technology |
| --- | --- |
| Windows installers (`vps`, `cli`, `ports`, `mc`, `claude`) | PowerShell (`*.ps1`) |
| Linux installers (`ports`, `mc`, `claude`) | POSIX `sh` (`*.sh`) |
| Binaries | Published as GitHub Releases, with `SHA256SUMS` |
| Windows architectures | x64 and ARM64 |
| Linux architectures | x86-64 and ARM64 (the `sh` installers also accept macOS on Apple Silicon) |

## 📋 Requirements

- Windows with PowerShell for the `.ps1` installers; `curl` and `sha256sum` (or `shasum`) for the `.sh` installers.
- Internet access to GitHub.
- onasor-vps additionally needs the Windows OpenSSH client.

## ⚙️ Installation

Run the command of the tool you want (see [Features](#-features)). To update, run the same command again.

### How the installer works

- It downloads the `.exe` from the tool's latest release, for your architecture (x64 or ARM64).
- It verifies its SHA-256 against the `SHA256SUMS` file of the same release.
- It copies it to `%LOCALAPPDATA%\Programs\<tool>` and adds that folder to your user PATH.
- On Linux, the `sh` installers do the same download and check, and install to `/usr/local/bin` (using sudo if needed) or `~/.local/bin`. Set `VERSION` or `DIR` to choose the version or the folder.

To choose the version, the folder, or to leave the PATH untouched on Windows:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/vps.ps1))) -Version v1.4.0 -Dir C:\tools -NoPath
```

Manual downloads are in [Releases](https://github.com/GonzaloRosano/onasor/releases). Tags are prefixed by tool: `vps-v*` for onasor-vps, `cli-v*` for onasor-cli, `ports-v*` for onasor-ports, `mc-v*` for onasor-mc and `claude-v*` for onasor-claude.

### Uninstall

Delete the `%LOCALAPPDATA%\Programs\<tool>` folder and remove it from the PATH (Settings › System › About › Advanced system settings › Environment Variables). On Linux, delete the binary from the folder where it was installed.

## 📁 Structure

| File | Purpose |
| --- | --- |
| `vps.ps1`, `cli.ps1`, `ports.ps1`, `mc.ps1`, `claude.ps1` | Windows installer for each tool |
| `ports.sh`, `mc.sh`, `claude.sh` | Linux installer for each tool |
