# install_antigravity.ps1 - Wrapper del instalador OFICIAL de Antigravity CLI (agy) en Windows.
#
# Filosofia: el CLI 'agy' es un binario Go NATIVO; NO usa Node.js ni npm. Por eso aqui
# NO instalamos FNM/Node (eso solo es necesario para el catalogo OPCIONAL de skills,
# ver install_skills). Delegamos en el instalador oficial (descarga + verificacion
# SHA512 + idempotencia) y anadimos lo unico que el oficial no garantiza: persistir el
# binario en el PATH de usuario. No requiere permisos de administrador.

$ErrorActionPreference = "Stop"
$BinDir  = Join-Path $env:LOCALAPPDATA "agy\bin"
$BinPath = Join-Path $BinDir "agy.exe"

Write-Host "=== Instalador Antigravity CLI (agy) para Windows ===" -ForegroundColor Cyan

# 1) Idempotencia: si ya existe, no reinstalar (se auto-actualiza solo).
if (Test-Path $BinPath) {
    Write-Host "OK 'agy.exe' ya esta instalado en $BinPath (se auto-actualiza en background)." -ForegroundColor Green
} else {
    Write-Host "Ejecutando el instalador oficial..." -ForegroundColor Yellow
    Invoke-RestMethod -Uri "https://antigravity.google/cli/install.ps1" | Invoke-Expression
}

# Comprobar el ejecutable instalado antes de persistir cambios de PATH.
if (!(Test-Path -LiteralPath $BinPath -PathType Leaf)) { throw "Falta el cliente en $BinPath." }
$version = & $BinPath --version
if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace(($version -join ''))) {
    throw "Fallo al ejecutar $BinPath --version. Revisa la instalacion."
}

# 2) Persistir el PATH de USUARIO de forma idempotente.
$userPath = [Environment]::GetEnvironmentVariable("Path", "User")
if (($userPath -split ';') -notcontains $BinDir) {
    $newPath = if ([string]::IsNullOrEmpty($userPath)) { $BinDir } else { "$BinDir;$userPath" }
    [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
    Write-Host "OK Anadido $BinDir al PATH de usuario." -ForegroundColor Green
} else {
    Write-Host "OK $BinDir ya estaba en el PATH de usuario." -ForegroundColor Green
}
# Cargar en la sesion actual de PowerShell.
$env:Path = "$BinDir;$env:Path"

# 3) Verificar.
$client = Get-Command agy -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
if ($client) {
    if ($client.Source -ne $BinPath) {
        throw "El PATH selecciona $($client.Source). Pon $BinDir antes de esa carpeta y repite."
    }
    Write-Host "`n=== Antigravity CLI lista ===" -ForegroundColor Green
    Write-Host "Version: $version"
    Write-Host "`nAviso: Abre una terminal NUEVA de PowerShell para que el PATH persista." -ForegroundColor Yellow
} else {
    Write-Host "Error: 'agy' no quedo en el PATH. Abre una terminal NUEVA de PowerShell." -ForegroundColor Red
    exit 1
}
