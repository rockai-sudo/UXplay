param(
    [Parameter(Mandatory = $true)]
    [string]$Source
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$vendorDir = Join-Path $root "vendor\uxplay"

if (-not (Test-Path $Source)) {
    throw "Source path does not exist: $Source"
}

New-Item -ItemType Directory -Path $vendorDir -Force | Out-Null
Copy-Item -Path (Join-Path $Source "*") -Destination $vendorDir -Recurse -Force

$uxplay = Join-Path $vendorDir "uxplay.exe"
if (-not (Test-Path $uxplay)) {
    Write-Warning "uxplay.exe was not found in vendor\uxplay. The manager will report this as blocked."
}

Write-Host "Vendor runtime prepared at $vendorDir"
