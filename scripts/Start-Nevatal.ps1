
param(
    [Parameter(Mandatory = $true)]
    [string]$AppPath,

    [string]$Executable = "npm"
)

$ErrorActionPreference = "Stop"

Write-Host "================================"
Write-Host " NEVATAL APPLICATION LAUNCHER"
Write-Host "================================"

if (!(Test-Path -LiteralPath $AppPath -PathType Container)) {
    throw "Application directory not found: $AppPath"
}

$command = Get-Command $Executable -ErrorAction SilentlyContinue

if (!$command) {
    throw "$Executable is not installed or not in PATH."
}

Write-Host "Application: $AppPath"
Write-Host "Executable: $Executable"

& "$PSScriptRoot\Detect-System.ps1"

Push-Location $AppPath

try {
    Write-Host "Starting Nevatal..."
    & $command.Source start

    if ($LASTEXITCODE -ne 0) {
        throw "Application exited with code $LASTEXITCODE"
    }
}
finally {
    Pop-Location
}
