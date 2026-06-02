param(
    [string]$PublisherName = "UXPlay Receiver",
    [string]$OutputPath = "",
    [switch]$TrustForCurrentUser
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot

if ([string]::IsNullOrWhiteSpace($OutputPath)) {
    $certDir = Join-Path $root "certs"
    $OutputPath = Join-Path $certDir "UXPlayReceiverSelfSigned.cer"
} else {
    $certDir = Split-Path -Parent $OutputPath
}

New-Item -ItemType Directory -Path $certDir -Force | Out-Null

$subject = "CN=$PublisherName"
$cert = New-SelfSignedCertificate `
    -Type CodeSigningCert `
    -Subject $subject `
    -FriendlyName "$PublisherName Self-Signed Code Signing" `
    -KeyAlgorithm RSA `
    -KeyLength 3072 `
    -HashAlgorithm SHA256 `
    -KeyUsage DigitalSignature `
    -CertStoreLocation "Cert:\CurrentUser\My" `
    -NotAfter (Get-Date).AddYears(3)

Export-Certificate -Cert $cert -FilePath $OutputPath | Out-Null

if ($TrustForCurrentUser) {
    Import-Certificate -FilePath $OutputPath -CertStoreLocation "Cert:\CurrentUser\Root" | Out-Null
}

[pscustomobject]@{
    Subject = $cert.Subject
    Thumbprint = $cert.Thumbprint
    PublicCertificate = $OutputPath
    TrustedForCurrentUser = [bool]$TrustForCurrentUser
}
