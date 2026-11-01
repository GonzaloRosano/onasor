<div align="center">

# Onasor

Herramientas de Onasor. Descargá el instalador, verificá el SHA-256 si querés, y listo. El código fuente está en repos privados.

[English](README.md) · [Releases](https://github.com/GonzaloRosano/onasor/releases) · [Privacidad](PRIVACY.md)

</div>

## Descargar

Los instaladores están en [Releases](https://github.com/GonzaloRosano/onasor/releases). El botón **Latest** del repo es el setup del Launcher.

| Herramienta | Qué es | Windows x64 | Más archivos |
| --- | --- | --- | --- |
| **Onasor Launcher** | Minecraft + modpack Aurelia (escritorio) | [Descargar setup](https://github.com/GonzaloRosano/onasor/releases/latest/download/onasor-launcher_0.1.0_x64-setup.exe) | [release](https://github.com/GonzaloRosano/onasor/releases/latest) |
| **onasor-vps** | Servidores SSH | [Descargar .exe](https://github.com/GonzaloRosano/onasor/releases/download/vps-v1.8.0/onasor-vps-windows-amd64.exe) | [vps-v1.8.0](https://github.com/GonzaloRosano/onasor/releases/tag/vps-v1.8.0) |
| **onasor-cli** | Gestión del PC | [Descargar .exe](https://github.com/GonzaloRosano/onasor/releases/download/cli-v1.2.0/onasor-cli-windows-amd64.exe) | [cli-v1.2.0](https://github.com/GonzaloRosano/onasor/releases/tag/cli-v1.2.0) |
| **onasor-ports** | Puertos y firewall | [Descargar .exe](https://github.com/GonzaloRosano/onasor/releases/download/ports-v1.2.0/onasor-ports-windows-amd64.exe) | [ports-v1.2.0](https://github.com/GonzaloRosano/onasor/releases/tag/ports-v1.2.0) |
| **onasor-mc** | Minecraft en terminal | [Descargar .exe](https://github.com/GonzaloRosano/onasor/releases/download/mc-v1.0.0/onasor-mc-windows-amd64.exe) | [mc-v1.0.0](https://github.com/GonzaloRosano/onasor/releases/tag/mc-v1.0.0) |
| **onasor-claude** | Panel de Claude Code | [Descargar .exe](https://github.com/GonzaloRosano/onasor/releases/download/claude-v1.2.1/onasor-claude-windows-amd64.exe) | [claude-v1.2.1](https://github.com/GonzaloRosano/onasor/releases/tag/claude-v1.2.1) |

En cada release está el archivo **SHA256SUMS** para comprobar que el archivo no se alteró:

```powershell
Get-FileHash .\onasor-vps-windows-amd64.exe -Algorithm SHA256
```

Compará el hash con la línea del mismo nombre en `SHA256SUMS`.

### Después de bajar

- **Launcher:** ejecutá el `setup.exe` (instalación por usuario, sin admin). Se actualiza solo.
- **CLI (`vps`, `cli`, `ports`, `mc`, `claude`):** poné el `.exe` donde quieras (por ejemplo `%LOCALAPPDATA%\Programs\<herramienta>\`) y agregá esa carpeta al PATH de tu usuario, o usá la ruta completa.

ARM64, Linux y macOS (Apple Silicon) están en el mismo release, si la herramienta los publica.

## Confianza

- Los binarios salen de este repo público (`GonzaloRosano/onasor`), en Releases con checksum.
- El Launcher firma las actualizaciones (minisign); no instala un update si la firma no coincide.
- No hace falta pegar scripts remotos en PowerShell para instalar.

## Opción avanzada: instalador en una línea

Si preferís automatizar (misma descarga + verificación SHA-256 + PATH):

```powershell
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/launcher.ps1 | iex
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/vps.ps1 | iex
# ... cli / ports / mc / claude igual
```

En Linux/macOS: `ports.sh`, `mc.sh`, `claude.sh` con `curl … | sh`.

## Privacidad / desinstalar

Política del Launcher: [PRIVACY.md](PRIVACY.md).

- CLI: borrá la carpeta del `.exe` y sacala del PATH.
- Launcher: desinstalá desde Configuración de Windows, o borrá `%LOCALAPPDATA%\Onasor Launcher`.
