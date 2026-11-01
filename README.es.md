<div align="center">

# Onasor

Descargas públicas e instaladores de una línea. El código fuente está en repos privados.

[English](README.md) · [Releases](https://github.com/GonzaloRosano/onasor/releases) · [Privacidad](PRIVACY.md)

</div>

## Instalar

Copiá el comando de la herramienta. Sin cuenta de GitHub y sin admin. Para actualizar, corré el mismo comando de nuevo.

### Escritorio

**Onasor Launcher** — launcher no oficial de Minecraft para el modpack Aurelia (Fabric). Inicia sesión con Microsoft; se actualiza solo.

```powershell
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/launcher.ps1 | iex
```

### Terminal (Windows)

| Herramienta | Para qué | Instalar |
| --- | --- | --- |
| **onasor-vps** | Servidores SSH, pestañas, túneles, claves | `irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/vps.ps1 \| iex` |
| **onasor-cli** | Gestión del PC desde la terminal | `irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/cli.ps1 \| iex` |
| **onasor-ports** | Puertos, procesos y firewall | `irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/ports.ps1 \| iex` |
| **onasor-mc** | Launcher de Minecraft (CLI) | `irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/mc.ps1 \| iex` |
| **onasor-claude** | Lanzador / panel de Claude Code | `irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/claude.ps1 \| iex` |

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
| [Releases](https://github.com/GonzaloRosano/onasor/releases) | Binarios + `SHA256SUMS`; también `packs` (modpacks) y `launcher-latest` (auto-update) |

## Desinstalar

- CLI: borrá `%LOCALAPPDATA%\Programs\<herramienta>` (o la carpeta en Unix) y sacala del PATH.
- Launcher: desinstalá desde Configuración de Windows, o borrá `%LOCALAPPDATA%\Onasor Launcher`.
