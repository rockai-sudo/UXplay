# Third-Party Notices

This repository contains a Windows manager and packaging scripts. Third-party
runtime binaries are intentionally excluded from source control.

## UxPlay

- Project: https://github.com/FDH2/UxPlay
- Windows packaging reference: https://github.com/leapbtw/uxplay-windows
- License: review the license shipped with the exact runtime version before
  redistribution.

Place approved runtime files in `vendor/uxplay` before creating a distributable
build.

## Bonjour / mDNS

Bonjour installers are optional and are not committed to this repository.
Confirm Apple's redistribution terms before bundling an installer in `redist`.
