# HP LaserJet Pro M1136 MFP for macOS

Print over USB from Preview and other Mac apps using **Command + P**. This community driver is independent of HP and Apple.

**[Download the Apple Silicon installer](https://github.com/sanithreddy06/hp-m1136-macos-driver/releases/download/v1.1.1/M1136-1.1.1-arm64.pkg)** · [Source and tools](https://github.com/sanithreddy06/hp-m1136-macos-driver/releases/download/v1.1.1/hp-m1136-macos-driver-1.1.1-arm64.zip) · [Checksums](releases/SHA256SUMS) · [Release notes](CHANGELOG.md)

## Before you install

- **Already printing?** Keep your current setup. Version 1.1.1 uses the same filter and printer definition as 1.0.0. The installer stops if it finds an existing M1136 installation.
- **Tested setup** — HP LaserJet Pro M1136 MFP, MacBook Air M5, macOS 27.2.1 (26B131). Other Apple Silicon Macs and macOS versions are unverified.
- **Unsigned package** — The installer is unsigned and unnotarized. Gatekeeper rejected it in a local security assessment. If macOS blocks the download, stop. Keep Gatekeeper and SIP enabled. See [Apple’s guidance](https://support.apple.com/en-us/102445) and the [reviewed source build procedure](docs/installation.md#build-from-source).

## Print your first page

1. Turn on one M1136, connect it by USB and load A4 paper. Connect it **before** running the installer so macOS can identify the printer.
2. Double-click **M1136-1.1.1-arm64.pkg**. If macOS permits installation, follow the prompts and authorize the new filter and local printer queue with an administrator account.
3. Open a PDF in Preview and press **Command + P**. Select **HP LaserJet Pro M1136 MFP**. Check the paper size, then print one page.

If the printer is missing, check the USB connection and [troubleshooting guide](docs/troubleshooting.md). Do not reset the printing system.

## What has been tested

| Feature | Evidence |
| --- | --- |
| USB printing, A4, grayscale, 600 × 600 dpi | Physically verified on the M5 setup above |
| Normal text and Dark two-page PDF | Three clear pages confirmed |
| US Letter and Toner Save (Draft) | Software conversion only |
| Installation and removal | Simulated with temporary files and mock CUPS commands. No clean-Mac installation verified |

The installer allows Apple Silicon on macOS 27.2 through 27.x. Intel and other macOS releases are outside its scope. Scanning is a separate experimental project and is excluded from this release.

## Diagnostics and removal

Extract the **Source and tools** ZIP and keep its folder intact. **Diagnose M1136.command** checks the printer without printing. **Uninstall M1136.command** asks for confirmation and requires a matching installation receipt. Both open Terminal. [Read the removal safeguards](docs/recovery.md).

## Technical references

[Install and build](docs/installation.md) · [Compatibility](docs/compatibility.md) · [How printing works](docs/architecture.md) · [Contributing](CONTRIBUTING.md) · [Security](SECURITY.md)

Includes the OpenPrinting foo2zjs XQX encoder and JBIG-KIT. See [GNU GPL v2](LICENSE) and [upstream attribution](NOTICE).
