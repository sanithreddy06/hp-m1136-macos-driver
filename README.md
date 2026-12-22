# HP LaserJet Pro M1136 MFP printing on macOS

A community USB print driver for Apple Silicon. Print from Preview and other Mac apps using **Command + P**. This project is independent of HP and Apple.

**Tested hardware** — HP LaserJet Pro M1136 MFP on a MacBook Air M5 running macOS 27.2.1 (26B131). The included ARM64 filter and printer definition are byte-for-byte copies of the physically tested pair. The installer has been simulated, but a fresh Mac installation has not been verified.

## Install without Terminal

Download **[M1136-1.1.0-arm64.pkg](https://github.com/sanithreddy06/hp-m1136-macos-driver/releases/download/v1.1.0/M1136-1.1.0-arm64.pkg)**. This community installer is for **new installations** on Apple Silicon with macOS 27.2 through 27.x.

1. Connect exactly one HP LaserJet Pro M1136 MFP over USB and turn it on.
2. Double-click the package. Follow Apple Installer and authorize installation with an administrator account.
3. Open a PDF in Preview, press Command + P and select HP LaserJet Pro M1136 MFP.

**Unsigned and unnotarized.** macOS may block this download. If so, stop and consult [Apple's security guidance](https://support.apple.com/en-us/102445). Keep system protections enabled. The ZIP includes the source build option.

Already printing? Skip this update. The filter and PPD are identical to 1.0.0. The installer refuses existing installations and does not migrate queues.

[Source and tools ZIP](https://github.com/sanithreddy06/hp-m1136-macos-driver/releases/download/v1.1.0/hp-m1136-macos-driver-1.1.0-arm64.zip) · [SHA-256 checksums](releases/SHA256SUMS)

## What works

| Feature | Evidence |
| --- | --- |
| USB, grayscale, 600 × 600 dpi, A4 | Physical output confirmed |
| Text, two-page PDF, Normal and Dark | Three clear pages confirmed by the owner |
| Letter and Toner Save | Software conversion tested only |
| New installation and removal | Simulated with temporary files and mock CUPS commands |
| Scanning, wireless printing, Intel | Outside this release |

The installer accepts macOS 27.2 through 27.x on Apple Silicon. Only 27.2.1 was physically tested. Future CUPS versions may remove PPD support.

## Help and maintenance

- [Installation and builds](docs/installation.md) · [Compatibility](docs/compatibility.md) · [Troubleshooting](docs/troubleshooting.md)
- [Uninstall and recovery](docs/recovery.md) · [How it works](docs/architecture.md) · [Release notes](CHANGELOG.md)
- [Contributing](CONTRIBUTING.md) · [Security](SECURITY.md) · [GPL v2](LICENSE) · [Attribution](NOTICE)

To inspect the setup, run `sh scripts/diagnose.sh`. To remove only a receipt-backed installation, run `sh scripts/uninstall.sh` and confirm when prompted.
