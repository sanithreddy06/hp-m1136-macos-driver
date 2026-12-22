## Install without Terminal

Download **[M1136-1.1.0-arm64.pkg](https://github.com/sanithreddy06/hp-m1136-macos-driver/releases/download/v1.1.0/M1136-1.1.0-arm64.pkg)**. This community installer is for **new installations** on Apple Silicon with macOS 27.2 through 27.x.

1. Connect exactly one HP LaserJet Pro M1136 MFP over USB and turn it on.
2. Double-click the package. Follow Apple Installer and authorize installation with an administrator account.
3. Open a PDF in Preview, press Command + P and select HP LaserJet Pro M1136 MFP.

**Unsigned and unnotarized.** macOS may block this download. If so, stop and consult [Apple's security guidance](https://support.apple.com/en-us/102445). Keep system protections enabled. The ZIP includes the source build option.

Already printing? Skip this update. The filter and PPD are identical to 1.0.0. The installer refuses existing installations and does not migrate queues.

The original driver was physically tested on a MacBook Air M5 running macOS 27.2.1. Apple Installer's existing-installation refusal was verified. Fresh installation and failure recovery were simulated, not tested on a clean Mac. Printing only. Independent of HP and Apple.

[Installation](https://github.com/sanithreddy06/hp-m1136-macos-driver/blob/v1.1.0/docs/installation.md) · [Recovery](https://github.com/sanithreddy06/hp-m1136-macos-driver/blob/v1.1.0/docs/recovery.md)
