$ErrorActionPreference = "Stop"

$appRoot = Split-Path -Parent $PSScriptRoot
$redistDir = Join-Path $appRoot "redist"
$bonjourCandidates = @(
    (Join-Path $redistDir "Bonjour64.msi"),
    (Join-Path $redistDir "Bonjour.msi"),
    (Join-Path $redistDir "BonjourPSSetup.exe")
)

function Test-BonjourInstalled {
    $service = Get-Service -Name "Bonjour Service" -ErrorAction SilentlyContinue
    if ($null -eq $service) {
        $service = Get-Service -Name "mDNSResponder" -ErrorAction SilentlyContinue
    }

    return $null -ne $service
}

if (-not (Test-BonjourInstalled)) {
    $installer = $bonjourCandidates | Where-Object { Test-Path $_ } | Select-Object -First 1
    if ($installer) {
        if ($installer.EndsWith(".msi", [StringComparison]::OrdinalIgnoreCase)) {
            Start-Process -FilePath "msiexec.exe" -ArgumentList "/i `"$installer`" /qn /norestart" -Wait
        } else {
            Start-Process -FilePath $installer -ArgumentList "/quiet" -Wait
        }
    }
}

$bonjourService = Get-Service -Name "Bonjour Service" -ErrorAction SilentlyContinue
if ($null -eq $bonjourService) {
    $bonjourService = Get-Service -Name "mDNSResponder" -ErrorAction SilentlyContinue
}

if ($null -ne $bonjourService -and $bonjourService.Status -ne "Running") {
    Start-Service -InputObject $bonjourService -ErrorAction SilentlyContinue
}

$firewallGroup = "UXPlay " + [string]([char]0x6295) + [string]([char]0x5F71) + [string]([char]0x63A5) + [string]([char]0x6536) + [string]([char]0x5668)
$airPlayUdpName = "UXPlay AirPlay UDP"

Get-NetFirewallRule -Group $firewallGroup -ErrorAction SilentlyContinue | Remove-NetFirewallRule
New-NetFirewallRule -Group $firewallGroup -DisplayName "UXPlay mDNS UDP 5353" -Direction Inbound -Action Allow -Protocol UDP -LocalPort 5353 -Profile Any -ErrorAction SilentlyContinue
New-NetFirewallRule -Group $firewallGroup -DisplayName "UXPlay AirPlay TCP 7000" -Direction Inbound -Action Allow -Protocol TCP -LocalPort 7000 -Profile Any -ErrorAction SilentlyContinue
New-NetFirewallRule -Group $firewallGroup -DisplayName "UXPlay AirPlay TCP 7001" -Direction Inbound -Action Allow -Protocol TCP -LocalPort 7001 -Profile Any -ErrorAction SilentlyContinue
New-NetFirewallRule -Group $firewallGroup -DisplayName "UXPlay AirPlay TCP 7100" -Direction Inbound -Action Allow -Protocol TCP -LocalPort 7100 -Profile Any -ErrorAction SilentlyContinue
New-NetFirewallRule -Group $firewallGroup -DisplayName "$airPlayUdpName 6000" -Direction Inbound -Action Allow -Protocol UDP -LocalPort 6000 -Profile Any -ErrorAction SilentlyContinue
New-NetFirewallRule -Group $firewallGroup -DisplayName "$airPlayUdpName 6001" -Direction Inbound -Action Allow -Protocol UDP -LocalPort 6001 -Profile Any -ErrorAction SilentlyContinue
New-NetFirewallRule -Group $firewallGroup -DisplayName "$airPlayUdpName 7011" -Direction Inbound -Action Allow -Protocol UDP -LocalPort 7011 -Profile Any -ErrorAction SilentlyContinue
