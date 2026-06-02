param(
    [string]$CertSubject = "UXPlay Receiver",
    [string[]]$Path,
    [string]$TimestampServer = "http://timestamp.digicert.com"
)

$ErrorActionPreference = "Stop"

if ($null -eq $Path -or $Path.Count -eq 0) {
    throw "Please provide at least one file path to sign."
}

$cert = Get-ChildItem Cert:\CurrentUser\My -CodeSigningCert |
    Where-Object { $_.Subject -like "*$CertSubject*" -and $_.HasPrivateKey } |
    Sort-Object NotAfter -Descending |
    Select-Object -First 1

if ($null -eq $cert) {
    throw "No code signing certificate with private key was found in Cert:\CurrentUser\My for subject '$CertSubject'. Run scripts\create-self-signed-cert.ps1 first."
}

foreach ($item in $Path) {
    $resolved = Resolve-Path -LiteralPath $item
    $signature = Set-AuthenticodeSignature `
        -FilePath $resolved.Path `
        -Certificate $cert `
        -HashAlgorithm SHA256 `
        -TimestampServer $TimestampServer

    $verify = Get-AuthenticodeSignature -FilePath $resolved.Path
    [pscustomobject]@{
        File = $resolved.Path
        SignStatus = $signature.Status
        VerifyStatus = $verify.Status
        Signer = $verify.SignerCertificate.Subject
        Thumbprint = $verify.SignerCertificate.Thumbprint
    }
}
