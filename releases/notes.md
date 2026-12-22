## HP LaserJet Pro M1136 MFP · USB printing

**[Download the Apple Silicon installer](https://github.com/sanithreddy06/hp-m1136-macos-driver/releases/download/v1.1.1/M1136-1.1.1-arm64.pkg)** · [Source and tools ZIP](https://github.com/sanithreddy06/hp-m1136-macos-driver/releases/download/v1.1.1/hp-m1136-macos-driver-1.1.1-arm64.zip) · [SHA-256 checksums](https://github.com/sanithreddy06/hp-m1136-macos-driver/releases/download/v1.1.1/SHA256SUMS)

Version 1.1.1 adds double-click diagnostic and uninstall shortcuts to the ZIP. The filter and PPD are unchanged. If you already print successfully, skip installation.

**The package is unsigned and unnotarized.** If macOS blocks it, keep Gatekeeper and SIP enabled. Review the [source build option](https://github.com/sanithreddy06/hp-m1136-macos-driver/blob/v1.1.1/docs/installation.md#build-from-source) or stop.

1. Connect one powered M1136 over USB and load A4 paper.
2. Double-click the PKG. If allowed by macOS, authorize installation to add the local queue.
3. Open a PDF in Preview, press Command + P and select HP LaserJet Pro M1136 MFP.

Physical test on a MacBook Air M5 with macOS 27.2.1 covered A4 at 600 dpi, Normal and Dark. US Letter and Toner Save were software-tested. Installation and removal were simulated. A fresh Mac installation remains unverified. Printing only.

[Help](https://github.com/sanithreddy06/hp-m1136-macos-driver/blob/v1.1.1/docs/troubleshooting.md) · [Removal](https://github.com/sanithreddy06/hp-m1136-macos-driver/blob/v1.1.1/docs/recovery.md)
