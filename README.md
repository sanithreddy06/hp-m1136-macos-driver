# HP LaserJet Pro M1136 MFP printing on macOS

A community USB print driver for Apple Silicon. Print from Preview and other Mac apps using **Command + P**. This project is independent of HP and Apple.

**Tested hardware** — HP LaserJet Pro M1136 MFP on a MacBook Air M5 running macOS 27.2.1 (26B131). The included ARM64 filter and printer definition are byte-for-byte copies of the physically tested pair. The installer has been simulated, but a fresh Mac installation has not been verified.

## Install version 1.0.0

1. [Download the ARM64 ZIP](https://github.com/sanithreddy06/hp-m1136-macos-driver/releases/download/v1.0.0/hp-m1136-macos-driver-1.0.0-arm64.zip) and compare its [SHA-256](releases/SHA256SUMS). Double-click the ZIP to extract it.
2. Power on the printer, connect it by USB and load A4 paper. Disconnect any second M1136.
3. Open Terminal, type `cd ` with a trailing space, drag the extracted folder into Terminal and press Return. Run the following command.

```sh
sh scripts/install.sh
```

4. Review the administrator prompt. The script needs permission to install a root-owned filter and removal receipt. It creates a local, unshared **HP_M1136** queue. It stops if a queue, PPD or driver directory already exists.
5. Open a PDF, press **Command + P**, select **HP LaserJet Pro M1136 MFP**, check paper size and print one page.

The prebuilt filter needs no compiler. It has an ad hoc signature and is not Developer ID signed or notarized. If macOS blocks it, leave security protections enabled and see the [source build instructions](docs/installation.md).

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
