
$ErrorActionPreference = "Continue"

Write-Host "================================"
Write-Host " NEVATAL GPU LAUNCHER"
Write-Host " WINDOWS SYSTEM INSPECTOR"
Write-Host "================================"

Write-Host "`n[1] OPERATING SYSTEM"

Get-CimInstance Win32_OperatingSystem |
    Select-Object Caption, Version, OSArchitecture |
    Format-List

Write-Host "`n[2] CPU"

Get-CimInstance Win32_Processor |
    Select-Object Name, NumberOfCores, NumberOfLogicalProcessors |
    Format-List

Write-Host "`n[3] MEMORY"

$ram = Get-CimInstance Win32_ComputerSystem

Write-Host ("Total RAM: {0:N2} GB" -f
    ($ram.TotalPhysicalMemory / 1GB))

Write-Host "`n[4] DISPLAY ADAPTER"

Get-CimInstance Win32_VideoController |
    Select-Object Name, DriverVersion |
    Format-Table -AutoSize

Write-Host "`n[5] NVIDIA GPU"

$nvidia = Get-Command nvidia-smi.exe `
    -ErrorAction SilentlyContinue

if ($nvidia) {
    & $nvidia.Source
} else {
    Write-Warning "NVIDIA-SMI NOT FOUND"
    Write-Host "GPU unavailable or driver not installed."
}

Write-Host "`n[6] CUDA"

$cuda = Get-Command nvcc.exe `
    -ErrorAction SilentlyContinue

if ($cuda) {
    & $cuda.Source --version
} else {
    Write-Host "CUDA Toolkit not detected."
}

Write-Host "`nNEVATAL SYSTEM CHECK COMPLETE"
