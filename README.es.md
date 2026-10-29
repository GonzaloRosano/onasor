<div align="center">

<h1>Onasor</h1>

<p>Herramientas de terminal para Windows y Linux, que se instalan con un solo comando.</p>

<p>
  <img alt="PowerShell" src="https://img.shields.io/badge/instalador-PowerShell-5391FE?logo=powershell&logoColor=white">
  <img alt="POSIX sh" src="https://img.shields.io/badge/instalador-POSIX%20sh-4EAA25?logo=gnubash&logoColor=white">
  <img alt="Plataformas" src="https://img.shields.io/badge/plataforma-Windows%20%7C%20Linux-informational">
  <img alt="Checksum" src="https://img.shields.io/badge/checksum-SHA--256-success">
  <a href="https://github.com/GonzaloRosano/onasor/releases"><img alt="Releases" src="https://img.shields.io/github/v/release/GonzaloRosano/onasor?label=%C3%BAltimo%20release"></a>
</p>

<p><a href="README.md">Read in English</a></p>

</div>

## 📖 Acerca de

Este repositorio aloja las descargas públicas de las herramientas de terminal de Onasor. Cada una se instala con un comando, sin cuenta de GitHub y sin permisos de administrador. Los instaladores de este repositorio bajan el binario ya compilado del [release](https://github.com/GonzaloRosano/onasor/releases) correspondiente y lo verifican antes de instalarlo. El código fuente de las herramientas no se publica aquí.

## ✨ Funcionalidades

### onasor-vps

Gestor de servidores SSH: lista tus servidores con su estado y abre sesiones ssh, sftp y túneles en pestañas. También ejecuta comandos remotos y administra claves.

```powershell
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/vps.ps1 | iex
```

Requiere el cliente OpenSSH de Windows (Configuración › Sistema › Características opcionales › Cliente OpenSSH). `onasor-vps doctor` verifica que esté todo.

### onasor-cli

Gestión del PC desde la terminal: monitor del sistema, uso de disco, temporales y duplicados, programas, inicio y servicios, automatizaciones y un mapa con relojes del mundo.

```powershell
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/cli.ps1 | iex
```

### onasor-ports

Puertos, procesos y firewall: qué escucha en cada puerto y si el firewall lo deja pasar. Permite terminar el proceso que ocupa un puerto y abrir o cerrar puertos en el Firewall de Windows, ufw o firewalld.

```powershell
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/ports.ps1 | iex
```

En Linux (se instala en `/usr/local/bin` con sudo, o en `~/.local/bin`):

```sh
curl -fsSL https://raw.githubusercontent.com/GonzaloRosano/onasor/main/ports.sh | sh
```

### onasor-mc

Launcher de Minecraft para la terminal: instancias separadas, vanilla, Fabric, Forge y NeoForge, mods y modpacks de Modrinth, y el Java correcto para cada versión, bajado solo. Para entrar se usa la cuenta Microsoft.

```powershell
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/mc.ps1 | iex
```

En Linux:

```sh
curl -fsSL https://raw.githubusercontent.com/GonzaloRosano/onasor/main/mc.sh | sh
```

### onasor-claude

Lanzador y panel de Claude Code: proyectos y sesiones para retomar con un click, cuota de 5 horas y 7 días, en qué se van los tokens, la memoria (auto-memoria y engram) y los ajustes (modelo, plugins, skills).

```powershell
irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/claude.ps1 | iex
```

En Linux:

```sh
curl -fsSL https://raw.githubusercontent.com/GonzaloRosano/onasor/main/claude.sh | sh
```

### Onasor Launcher (en desarrollo)

Lanzador no oficial y gratuito de Minecraft: Java Edition, hecho para instalar y actualizar el modpack Aurelia (Fabric) y entrar a su servidor sin abrir el launcher vanilla. Inicia sesión con tu cuenta Microsoft (código de dispositivo); el token se guarda cifrado en tu equipo y no sale de él. No está afiliado a Mojang ni a Microsoft. Todavía no está disponible. Mirá la [política de privacidad](PRIVACY.md).

## 🧰 Stack

| Componente | Tecnología |
| --- | --- |
| Instaladores de Windows (`vps`, `cli`, `ports`, `mc`, `claude`) | PowerShell (`*.ps1`) |
| Instaladores de Linux (`ports`, `mc`, `claude`) | POSIX `sh` (`*.sh`) |
| Binarios | Publicados como GitHub Releases, con `SHA256SUMS` |
| Arquitecturas en Windows | x64 y ARM64 |
| Arquitecturas en Linux | x86-64 y ARM64 (los instaladores `sh` también aceptan macOS en Apple Silicon) |

## 📋 Requisitos

- Windows con PowerShell para los instaladores `.ps1`; `curl` y `sha256sum` (o `shasum`) para los `.sh`.
- Acceso a internet hacia GitHub.
- onasor-vps necesita además el cliente OpenSSH de Windows.

## ⚙️ Instalación

Corré el comando de la herramienta que quieras (ver [Funcionalidades](#-funcionalidades)). Para actualizar, volvé a correr el mismo comando.

### Cómo funciona el instalador

- Descarga el `.exe` del último release de la herramienta, para tu arquitectura (x64 o ARM64).
- Verifica su SHA-256 contra `SHA256SUMS` del mismo release.
- Lo copia a `%LOCALAPPDATA%\Programs\<herramienta>` y agrega esa carpeta al PATH de tu usuario.
- En Linux, los instaladores `sh` hacen la misma descarga y verificación, e instalan en `/usr/local/bin` (con sudo si hace falta) o en `~/.local/bin`. Con `VERSION` o `DIR` se elige la versión o la carpeta.

Para elegir la versión, la carpeta o no tocar el PATH en Windows:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/vps.ps1))) -Version v1.4.0 -Dir C:\herramientas -NoPath
```

Las descargas manuales están en [Releases](https://github.com/GonzaloRosano/onasor/releases). Los tags llevan prefijo por herramienta: `vps-v*` para onasor-vps, `cli-v*` para onasor-cli, `ports-v*` para onasor-ports, `mc-v*` para onasor-mc y `claude-v*` para onasor-claude.

### Desinstalar

Borrá la carpeta `%LOCALAPPDATA%\Programs\<herramienta>` y sacala del PATH (Configuración › Sistema › Acerca de › Configuración avanzada del sistema › Variables de entorno). En Linux, borrá el binario de la carpeta donde se instaló.

## 📁 Estructura

| Archivo | Función |
| --- | --- |
| `vps.ps1`, `cli.ps1`, `ports.ps1`, `mc.ps1`, `claude.ps1` | Instalador de Windows de cada herramienta |
| `ports.sh`, `mc.sh`, `claude.sh` | Instalador de Linux de cada herramienta |
