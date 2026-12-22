Download **hp-m1136-macos-driver-1.0.0-arm64.zip** and **SHA256SUMS** below. The ZIP includes the ARM64 filter, corresponding GPL source and scripts. No compilation is required.

1. Verify the ZIP with `shasum -a 256 -c SHA256SUMS`. Extract the archive.
2. Connect one powered HP LaserJet Pro M1136 MFP over USB.
3. Open Terminal in the extracted folder and run `sh scripts/install.sh`. Administrator access installs the filter and removal receipt.
4. In Preview press Command + P and select HP LaserJet Pro M1136 MFP.

The driver and PPD were physically tested on an M5 MacBook Air with macOS 27.2.1. The installer has been tested in simulation only. This community release is ad hoc signed and unnotarized. It supports printing only. Leave existing working installations in place.

[Installation](https://github.com/sanithreddy06/hp-m1136-macos-driver/blob/v1.0.0/docs/installation.md) · [Compatibility](https://github.com/sanithreddy06/hp-m1136-macos-driver/blob/v1.0.0/docs/compatibility.md) · [Removal](https://github.com/sanithreddy06/hp-m1136-macos-driver/blob/v1.0.0/docs/recovery.md)
