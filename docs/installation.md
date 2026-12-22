# Installation and verification

## Double-click installer

Download [M1136-1.1.1-arm64.pkg](https://github.com/sanithreddy06/hp-m1136-macos-driver/releases/download/v1.1.1/M1136-1.1.1-arm64.pkg) for a fresh installation. If you already have a working M1136 queue, skip this release. Connect one powered M1136 by USB before opening Installer. Double-click the PKG, continue through the welcome and license pages, and authorize installation. Administrator access is required to create a root-owned filter, a receipt and a local CUPS queue. Load A4 paper, open a PDF in Preview and select HP LaserJet Pro M1136 MFP in the print dialog.

The package is unsigned and unnotarized. macOS may prevent opening it. If blocked, stop and consult [Apple’s guidance](https://support.apple.com/en-us/102445). Do not disable Gatekeeper or SIP. If setup fails, open Window → Installer Log in Installer to check for a missing USB printer, duplicate driver or queue. Avoid sharing logs publicly. See [recovery](recovery.md) before retrying.

## ZIP and command-line alternative

Download the ARM64 ZIP and SHA256SUMS from the same [release](https://github.com/sanithreddy06/hp-m1136-macos-driver/releases/tag/v1.1.1). In the download directory run `grep "zip$" SHA256SUMS | shasum -a 256 -c -`. Expect OK. Check that the checksum also matches the one in this repository. A checksum verifies content against its reference and does not authenticate a publisher.

Extract the ZIP, open Terminal in the extracted folder, connect one powered M1136 over USB and run `sh scripts/install.sh`. Use an administrator account that can manage printers. The installer checks the local CUPS scheduler, architecture, OS, tools, files and USB URI. The preflight PPD check can warn about the missing filter before installation. The second check requires the installed filter.

The script uses sudo for the new filter and receipt under /Library/Printers/M1136. It passes the filter over standard input and checks its hash after copying. CUPS manages its own PPD. The script does not change the system default, enable sharing, install firmware or edit cupsd.conf. It does not send a test job automatically.

Run `sh scripts/diagnose.sh`. Confirm that the printer is accepting requests and that the PPD passes. Print a short PDF from Preview. A completed job alone does not confirm physical output.

## Build from source

If macOS blocks the package, skip the prebuilt installation. Review the source and scripts in the extracted folder first. In Terminal, type `cd ` with a trailing space, drag the extracted folder into Terminal, then press Return. Run the checks below before using the source installer. Stop if your security policy prevents building or installing local code.

Use Apple Command Line Tools, the macOS SDK and Apple's bundled CUPS development headers. No Homebrew packages or downloaded dependencies are required. The reference build used Apple clang 21.0.0 (clang-2100.4.1.1), macOS SDK 27.2 and ARM64. On the reference system the following rebuild produced the same bytes.

```sh
sh scripts/build.sh
cmp build/rastertoxqx driver/rastertoxqx
sh tests/smoke.sh
```

The script runs the compiler inside build/ with output name rastertoxqx. The executable path, linker and SDK can change the signature or UUID. A different toolchain may produce a different hash. Review unexpected differences before installing. Run `sh scripts/install.sh --source` for a fresh source installation. This rebuilds and installs the local output using the same collision checks. If a downloaded binary is blocked, do not remove quarantine flags or lower security settings.

The reference PPD was compiled with ppdc 2.3.4. Recreate it in a temporary folder using `ppdc -d build ppd/model.drv`, then compare it with ppd/m1136.ppd. The installer always uses the checked-in definition.
