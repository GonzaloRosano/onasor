<div align="center">

# Onasor

Herramientas de Onasor. Descargá el instalador, verificá el SHA-256 si querés, y listo. El código fuente está en repos privados (el launcher es [open source](https://github.com/GonzaloRosano/onasor-launcher)).

[English](README.md) · [Releases](https://github.com/GonzaloRosano/onasor/releases) · [Privacidad](PRIVACY.md)

</div>

## Onasor Launcher 0.2.0

Launcher de escritorio para el modpack Aurelia (Fabric).

Código fuente (MIT): [`GonzaloRosano/onasor-launcher`](https://github.com/GonzaloRosano/onasor-launcher).

| SO | Descargar |
| --- | --- |
| **Windows x64** | [onasor-launcher_0.2.0_x64-setup.exe](https://github.com/GonzaloRosano/onasor/releases/download/launcher-v0.2.0/onasor-launcher_0.2.0_x64-setup.exe) |
| **Linux x64** | [onasor-launcher_0.2.0_amd64.AppImage](https://github.com/GonzaloRosano/onasor/releases/download/launcher-v0.2.0/onasor-launcher_0.2.0_amd64.AppImage) |
| **macOS Apple Silicon** | [onasor-launcher_0.2.0_aarch64.dmg](https://github.com/GonzaloRosano/onasor/releases/download/launcher-v0.2.0/onasor-launcher_0.2.0_aarch64.dmg) |
| Checksums | [SHA256SUMS](https://github.com/GonzaloRosano/onasor/releases/download/launcher-v0.2.0/SHA256SUMS) |
| Todos los archivos | [Release launcher-v0.2.0](https://github.com/GonzaloRosano/onasor/releases/tag/launcher-v0.2.0) |

- **Windows:** ejecutá el setup (sin admin). Si SmartScreen aparece: **Más información → Ejecutar de todas formas**.
- **Linux:** `chmod +x` el AppImage y ejecutalo.
- **macOS:** abrí el DMG. Si Gatekeeper bloquea: clic derecho → Abrir.

**Code signing:** los instaladores de Windows usan (o solicitarán) firma Authenticode vía [SignPath Foundation](https://signpath.org/) para el proyecto OSS. Política: [CODE_SIGNING.md](https://github.com/GonzaloRosano/onasor-launcher/blob/master/docs/CODE_SIGNING.md).

## Otras herramientas (CLI)

| Herramienta | Qué es | Windows x64 | Más archivos |
| --- | --- | --- | --- |
| **onasor-vps** | Servidores SSH | [Descargar .exe](https://github.com/GonzaloRosano/onasor/releases/download/vps-v1.8.0/onasor-vps-windows-amd64.exe) | [vps-v1.8.0](https://github.com/GonzaloRosano/onasor/releases/tag/vps-v1.8.0) |
| **onasor-cli** | Gestión del PC | [Descargar .exe](https://github.com/GonzaloRosano/onasor/releases/download/cli-v1.2.0/onasor-cli-windows-amd64.exe) | [cli-v1.2.0](https://github.com/GonzaloRosano/onasor/releases/tag/cli-v1.2.0) |
| **onasor-ports** | Puertos y firewall | [Descargar .exe](https://github.com/GonzaloRosano/onasor/releases/download/ports-v1.2.0/onasor-ports-windows-amd64.exe) | [ports-v1.2.0](https://github.com/GonzaloRosano/onasor/releases/tag/ports-v1.2.0) |
| **onasor-mc** | Minecraft en terminal | [Descargar .exe](https://github.com/GonzaloRosano/onasor/releases/download/mc-v1.0.0/onasor-mc-windows-amd64.exe) | [mc-v1.0.0](https://github.com/GonzaloRosano/onasor/releases/tag/mc-v1.0.0) |
| **onasor-claude** | Panel de Claude Code | [Descargar .exe](https://github.com/GonzaloRosano/onasor/releases/download/claude-v1.2.1/onasor-claude-windows-amd64.exe) | [claude-v1.2.1](https://github.com/GonzaloRosano/onasor/releases/tag/claude-v1.2.1) |

En cada release está **SHA256SUMS**.

### CLI después de bajar

Poné el `.exe` donde quieras (p. ej. `%LOCALAPPDATA%\Programs\<herramienta>\`) y agregá esa carpeta al PATH de usuario.

## Confianza

- Binarios en Releases de este repo, con checksum.
- El Launcher firma las actualizaciones (minisign).
- No hace falta pegar scripts en PowerShell para instalar.

## Opción avanzada: instalador en una línea (Windows)

```powershell
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/launcher.ps1 | iex
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/vps.ps1 | iex
```

En Linux/macOS para las CLI: `ports.sh`, `mc.sh`, `claude.sh` con `curl … | sh`.

## Privacidad / desinstalar

Política del Launcher: [PRIVACY.md](PRIVACY.md).

- CLI: borrá la carpeta del `.exe` y sacala del PATH.
- Launcher: desinstalá desde el sistema, o borrá la carpeta de datos de la app.
