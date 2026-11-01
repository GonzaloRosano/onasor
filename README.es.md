<div align="center">

# Onasor

Descargas públicas e instaladores de una línea. El código fuente está en repos privados.

[English](README.md) · [Releases](https://github.com/GonzaloRosano/onasor/releases) · [Privacidad](PRIVACY.md)

</div>

## Descargas

Los `.exe` / binarios están en **Releases** (no en el árbol del repo). El release [Latest](https://github.com/GonzaloRosano/onasor/releases/latest) es el instalador del Launcher.

| Herramienta | Windows (x64) | Otros | Release |
| --- | --- | --- | --- |
| **Onasor Launcher** | [setup.exe](https://github.com/GonzaloRosano/onasor/releases/latest) | — | [`launcher-v*`](https://github.com/GonzaloRosano/onasor/releases?q=launcher-v&expanded=true) |
| **onasor-vps** | [amd64.exe](https://github.com/GonzaloRosano/onasor/releases/download/vps-v1.8.0/onasor-vps-windows-amd64.exe) | [arm64](https://github.com/GonzaloRosano/onasor/releases/download/vps-v1.8.0/onasor-vps-windows-arm64.exe) · [linux](https://github.com/GonzaloRosano/onasor/releases/download/vps-v1.8.0/onasor-vps-linux-amd64) · [mac](https://github.com/GonzaloRosano/onasor/releases/download/vps-v1.8.0/onasor-vps-darwin-arm64) | [`vps-v1.8.0`](https://github.com/GonzaloRosano/onasor/releases/tag/vps-v1.8.0) |
| **onasor-cli** | [amd64.exe](https://github.com/GonzaloRosano/onasor/releases/download/cli-v1.2.0/onasor-cli-windows-amd64.exe) | [arm64](https://github.com/GonzaloRosano/onasor/releases/download/cli-v1.2.0/onasor-cli-windows-arm64.exe) | [`cli-v1.2.0`](https://github.com/GonzaloRosano/onasor/releases/tag/cli-v1.2.0) |
| **onasor-ports** | [amd64.exe](https://github.com/GonzaloRosano/onasor/releases/download/ports-v1.2.0/onasor-ports-windows-amd64.exe) | [arm64](https://github.com/GonzaloRosano/onasor/releases/download/ports-v1.2.0/onasor-ports-windows-arm64.exe) · [linux](https://github.com/GonzaloRosano/onasor/releases/download/ports-v1.2.0/onasor-ports-linux-amd64) · [mac](https://github.com/GonzaloRosano/onasor/releases/download/ports-v1.2.0/onasor-ports-darwin-arm64) | [`ports-v1.2.0`](https://github.com/GonzaloRosano/onasor/releases/tag/ports-v1.2.0) |
| **onasor-mc** | [amd64.exe](https://github.com/GonzaloRosano/onasor/releases/download/mc-v1.0.0/onasor-mc-windows-amd64.exe) | [arm64](https://github.com/GonzaloRosano/onasor/releases/download/mc-v1.0.0/onasor-mc-windows-arm64.exe) · [linux](https://github.com/GonzaloRosano/onasor/releases/download/mc-v1.0.0/onasor-mc-linux-amd64) · [mac](https://github.com/GonzaloRosano/onasor/releases/download/mc-v1.0.0/onasor-mc-darwin-arm64) | [`mc-v1.0.0`](https://github.com/GonzaloRosano/onasor/releases/tag/mc-v1.0.0) |
| **onasor-claude** | [amd64.exe](https://github.com/GonzaloRosano/onasor/releases/download/claude-v1.2.1/onasor-claude-windows-amd64.exe) | [arm64](https://github.com/GonzaloRosano/onasor/releases/download/claude-v1.2.1/onasor-claude-windows-arm64.exe) · [linux](https://github.com/GonzaloRosano/onasor/releases/download/claude-v1.2.1/onasor-claude-linux-amd64) · [mac](https://github.com/GonzaloRosano/onasor/releases/download/claude-v1.2.1/onasor-claude-darwin-arm64) | [`claude-v1.2.1`](https://github.com/GonzaloRosano/onasor/releases/tag/claude-v1.2.1) |

Cada release incluye `SHA256SUMS` para verificar la descarga.

## Instalar con un comando

Sin cuenta de GitHub y sin admin. Para actualizar, corré el mismo comando de nuevo.

### Escritorio

**Onasor Launcher** — launcher no oficial de Minecraft para el modpack Aurelia (Fabric). Inicia sesión con Microsoft; se actualiza solo.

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

`onasor-vps` necesita el cliente OpenSSH de Windows (`onasor-vps doctor` lo chequea).

### Terminal (Linux / macOS Apple Silicon)

```sh
curl -fsSL https://raw.githubusercontent.com/GonzaloRosano/onasor/main/ports.sh | sh
curl -fsSL https://raw.githubusercontent.com/GonzaloRosano/onasor/main/mc.sh | sh
curl -fsSL https://raw.githubusercontent.com/GonzaloRosano/onasor/main/claude.sh | sh
```

## Cómo funcionan los instaladores

1. Buscan el último release de esa herramienta (`vps-v*`, `cli-v*`, `ports-v*`, `mc-v*`, `claude-v*`, `launcher-v*`).
2. Bajan el binario / setup de tu arquitectura.
3. Verifican el SHA-256 contra `SHA256SUMS` del mismo release.
4. Instalan en tu carpeta de usuario y (las CLI) lo agregan al PATH.

Opciones en Windows:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/vps.ps1))) -Version v1.4.0 -Dir C:\herramientas -NoPath
```

En Unix, definí `VERSION` o `DIR` antes de pasar el script a `sh`.

## Estructura

| Ruta | Rol |
| --- | --- |
| `*.ps1` / `*.sh` | Instaladores públicos (URLs fijas — no renombrar) |
| `tools.json` | Catálogo de herramientas y prefijos de tag |
| `PRIVACY.md` | Política de privacidad del Launcher |
| [Releases](https://github.com/GonzaloRosano/onasor/releases) | **Los `.exe` y binarios** + `SHA256SUMS`; también `packs` (modpacks) y `launcher-latest` (feed de auto-update, no es el instalador) |

## Desinstalar

- CLI: borrá `%LOCALAPPDATA%\Programs\<herramienta>` (o la carpeta en Unix) y sacala del PATH.
- Launcher: desinstalá desde Configuración de Windows, o borrá `%LOCALAPPDATA%\Onasor Launcher`.
