<div align="center">

# Onasor

Herramientas de Onasor. Descargá el instalador, verificá el SHA-256 si querés, y listo. El código fuente está en repos privados.

[English](README.md) · [Releases](https://github.com/GonzaloRosano/onasor/releases) · [Privacidad](PRIVACY.md)

</div>

## Onasor Launcher

Launcher de escritorio para el modpack Aurelia (Fabric). Windows, Linux y macOS (Apple Silicon).

Código fuente (MIT): [`GonzaloRosano/onasor-launcher`](https://github.com/GonzaloRosano/onasor-launcher).

| SO | Archivo |
| --- | --- |
| **Windows x64** | [setup.exe](https://github.com/GonzaloRosano/onasor/releases/latest) (Latest = instalador Windows) |
| **Linux x64** | `onasor-launcher_*_amd64.AppImage` en el [mismo release](https://github.com/GonzaloRosano/onasor/releases/latest) |
| **macOS Apple Silicon** | `onasor-launcher_*_aarch64.dmg` en el [mismo release](https://github.com/GonzaloRosano/onasor/releases/latest) |

- Windows: ejecutá el setup (sin admin). Se actualiza solo.
- Linux: `chmod +x` el AppImage y ejecutalo.
- macOS: abrí el DMG. Si Gatekeeper bloquea: clic derecho → Abrir.
- Checksums: archivo `SHA256SUMS` del release.

### Windows: aviso de SmartScreen

Microsoft puede mostrar *“Windows protegió su PC”* / *Unknown publisher* en instaladores nuevos. No es malware: el archivo sale de este repo y podés verificar `SHA256SUMS`.

Para instalar igual:
1. En la pantalla azul, **Más información**.
2. **Ejecutar de todas formas**.

**Code signing:** los instaladores de Windows de Onasor Launcher usan (o solicitarán) firma Authenticode a través de [SignPath Foundation](https://signpath.org/) para el proyecto open source [`onasor-launcher`](https://github.com/GonzaloRosano/onasor-launcher). Política: [CODE_SIGNING.md](https://github.com/GonzaloRosano/onasor-launcher/blob/master/docs/CODE_SIGNING.md).

## Otras herramientas (CLI)

| Herramienta | Qué es | Windows x64 | Más archivos |
| --- | --- | --- | --- |
| **onasor-vps** | Servidores SSH | [Descargar .exe](https://github.com/GonzaloRosano/onasor/releases/download/vps-v1.8.0/onasor-vps-windows-amd64.exe) | [vps-v1.8.0](https://github.com/GonzaloRosano/onasor/releases/tag/vps-v1.8.0) |
| **onasor-cli** | Gestión del PC | [Descargar .exe](https://github.com/GonzaloRosano/onasor/releases/download/cli-v1.2.0/onasor-cli-windows-amd64.exe) | [cli-v1.2.0](https://github.com/GonzaloRosano/onasor/releases/tag/cli-v1.2.0) |
| **onasor-ports** | Puertos y firewall | [Descargar .exe](https://github.com/GonzaloRosano/onasor/releases/download/ports-v1.2.0/onasor-ports-windows-amd64.exe) | [ports-v1.2.0](https://github.com/GonzaloRosano/onasor/releases/tag/ports-v1.2.0) |
| **onasor-mc** | Minecraft en terminal | [Descargar .exe](https://github.com/GonzaloRosano/onasor/releases/download/mc-v1.0.0/onasor-mc-windows-amd64.exe) | [mc-v1.0.0](https://github.com/GonzaloRosano/onasor/releases/tag/mc-v1.0.0) |
| **onasor-claude** | Panel de Claude Code | [Descargar .exe](https://github.com/GonzaloRosano/onasor/releases/download/claude-v1.2.1/onasor-claude-windows-amd64.exe) | [claude-v1.2.1](https://github.com/GonzaloRosano/onasor/releases/tag/claude-v1.2.1) |

En cada release está **SHA256SUMS**. Ejemplo:

```powershell
Get-FileHash .\onasor-vps-windows-amd64.exe -Algorithm SHA256
```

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
