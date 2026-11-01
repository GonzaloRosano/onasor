<#
  Instala o actualiza Onasor Launcher (launcher no oficial para play.michiscraft.grosano.com) desde
  las descargas públicas de github.com/GonzaloRosano/onasor. No necesita cuenta de GitHub ni
  permisos de administrador: se instala para tu usuario.

  Uso:
    irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/launcher.ps1 | iex

  Con opciones (versión puntual, otra carpeta, con asistente en pantalla):
    & ([scriptblock]::Create((irm https://raw.githubusercontent.com/GonzaloRosano/onasor/main/launcher.ps1))) -Version v0.1.0 -Dir C:\juegos\launcher -Interactive
#>
param(
    [string]$Version = "",
    [string]$Dir = "",
    [switch]$Interactive
)

$Repo = "GonzaloRosano/onasor"
$Tool = "onasor-launcher"
$Prefix = "launcher-v"

# Continue y errores explícitos: en PowerShell 5.1, Stop vuelve fatal cualquier
# salida a stderr; y throw (no exit) para no cerrar la terminal al correr con iex
$ErrorActionPreference = "Continue"
$ProgressPreference = "SilentlyContinue"   # la barra de progreso hace lentísimo Invoke-WebRequest en 5.1
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

function Fail($msg) {
    Write-Host "x $msg" -ForegroundColor Red
    throw "instalación cancelada"
}

if ($env:PROCESSOR_ARCHITECTURE -eq "ARM64") { Fail "por ahora solo hay versión para Windows de 64 bits (x64)" }

# 1. Release a instalar: el último del launcher, o el pedido
$headers = @{ "User-Agent" = "onasor-installer"; "Accept" = "application/vnd.github+json" }
try {
    $releases = Invoke-RestMethod "https://api.github.com/repos/$Repo/releases?per_page=100" -Headers $headers -ErrorAction Stop
} catch {
    Fail "no pude consultar las descargas de $Repo ($($_.Exception.Message))"
}
$want = if ($Version) { $Prefix + $Version.TrimStart("v") } else { "" }
$release = $releases | Where-Object { -not $_.draft -and -not $_.prerelease -and $_.tag_name -like "$Prefix*" -and (-not $want -or $_.tag_name -eq $want) } | Select-Object -First 1
if (-not $release) { Fail "no encontré un release de Onasor Launcher $(if ($Version) { $Version })" }
$ver = $release.tag_name.Substring($Prefix.Length)

# 2. Instalador y SHA256SUMS del mismo release
$assetName = "${Tool}_${ver}_x64-setup.exe"
$asset = $release.assets | Where-Object { $_.name -eq $assetName }
$sums = $release.assets | Where-Object { $_.name -eq "SHA256SUMS" }
if (-not $asset -or -not $sums) { Fail "el release $($release.tag_name) no tiene $assetName" }

$tmp = Join-Path ([IO.Path]::GetTempPath()) ("$Tool-install-" + [guid]::NewGuid())
New-Item -ItemType Directory -Path $tmp -ErrorAction Stop | Out-Null
try {
    Write-Host "> descargando Onasor Launcher $ver..."
    $exe = Join-Path $tmp $assetName
    try {
        Invoke-WebRequest $asset.browser_download_url -OutFile $exe -UseBasicParsing -Headers $headers -ErrorAction Stop
        $sumText = (Invoke-WebRequest $sums.browser_download_url -UseBasicParsing -Headers $headers -ErrorAction Stop).Content
    } catch {
        Fail "falló la descarga ($($_.Exception.Message))"
    }
    if ($sumText -is [byte[]]) { $sumText = [Text.Encoding]::ASCII.GetString($sumText) }

    # 3. Verificar el SHA-256 contra SHA256SUMS del mismo release
    $line = ($sumText -split "`n") | Where-Object { $_ -match ([regex]::Escape($assetName) + '\s*$') } | Select-Object -First 1
    $expected = if ($line) { ($line -split '\s+')[0].ToLower() } else { "" }
    $actual = (Get-FileHash $exe -Algorithm SHA256).Hash.ToLower()
    if (-not $expected -or $expected -ne $actual) { Fail "el SHA-256 no coincide: descarga corrupta o alterada" }

    # 4. Instalar para este usuario (si está abierto, el instalador pide cerrarlo)
    Write-Host "> instalando..."
    $installArgs = @()
    if (-not $Interactive) { $installArgs += "/S" }
    if ($Dir) { $installArgs += "/D=$Dir" }   # /D tiene que ir al final y sin comillas
    $p = Start-Process -FilePath $exe -ArgumentList $installArgs -Wait -PassThru
    if ($p.ExitCode -ne 0) { Fail "el instalador terminó con código $($p.ExitCode)" }
} finally {
    Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
}

$where = if ($Dir) { $Dir } else { Join-Path $env:LOCALAPPDATA "Onasor Launcher" }
Write-Host "v Onasor Launcher $ver instalado en $where" -ForegroundColor Green
Write-Host "  ábrelo desde el menú Inicio; se actualiza solo cuando hay versión nueva"
