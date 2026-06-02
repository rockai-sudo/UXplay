param(
    [string]$Configuration = "Release",
    [switch]$AllowMissingRuntime
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$project = Join-Path $root "src\UXPlayReceiver.Manager\UXPlayReceiver.Manager.csproj"
$publishDir = Join-Path $root "dist\app"
$vendorDir = Join-Path $root "vendor\uxplay"
$binDir = Join-Path $publishDir "bin"
$tempRoot = Join-Path $env:TEMP "UXPlayReceiverBuild"
$baseIntermediateOutputPath = Join-Path $tempRoot "obj\"
$baseOutputPath = Join-Path $tempRoot "bin\"
$tempPublishDir = Join-Path $tempRoot "publish"
$appIconPath = Join-Path $env:TEMP "UXPlayIcon\app-icon.ico"
if (-not (Test-Path $appIconPath)) {
    $appIconPath = ""
}

$env:DOTNET_SKIP_FIRST_TIME_EXPERIENCE = "1"
$env:DOTNET_CLI_TELEMETRY_OPTOUT = "1"

$uxPlayPath = Join-Path $vendorDir "uxplay.exe"
if (-not (Test-Path $uxPlayPath) -and -not $AllowMissingRuntime) {
    throw "vendor\uxplay\uxplay.exe is required for a distributable build. Add the UxPlay runtime, or pass -AllowMissingRuntime to publish only the manager app for development."
}

$sdks = dotnet --list-sdks
if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace(($sdks | Out-String))) {
    throw ".NET 8 SDK is required to publish the manager app. Install .NET 8 SDK, then rerun this script."
}

dotnet publish $project -c $Configuration -r win-x64 --self-contained true `
    -p:BaseIntermediateOutputPath=$baseIntermediateOutputPath `
    -p:BaseOutputPath=$baseOutputPath `
    -p:AppIconPath=$appIconPath `
    -p:PublishSingleFile=true `
    -p:IncludeNativeLibrariesForSelfExtract=true `
    -o $tempPublishDir
if ($LASTEXITCODE -ne 0) {
    throw "dotnet publish failed with exit code $LASTEXITCODE."
}

if (Test-Path $publishDir) {
    Remove-Item -LiteralPath $publishDir -Recurse -Force
}
New-Item -ItemType Directory -Path $binDir -Force | Out-Null
Copy-Item -Path (Join-Path $tempPublishDir "*") -Destination $publishDir -Recurse -Force

if (Test-Path $vendorDir) {
    Copy-Item -Path (Join-Path $vendorDir "*") -Destination $binDir -Recurse -Force
} else {
    Write-Warning "Development publish only: vendor\uxplay does not exist, so the output cannot receive AirPlay streams."
}

if (-not (Test-Path (Join-Path $publishDir "UXPlayReceiver.exe"))) {
    throw "Publish did not produce UXPlayReceiver.exe."
}

Write-Host "Published to $publishDir"
