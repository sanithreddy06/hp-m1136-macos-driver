# Release history

## 1.1.1 — 2026-12-22

Adds Finder shortcuts for the diagnostic and guarded removal scripts. Clarifies setup, compatibility and the unsigned package limitation. The filter, PPD, encoder, USB detection and installation logic are unchanged. No upgrade is needed for a working queue.

## 1.1.0 — 2026-12-22

Adds a double-click macOS Installer package for fresh USB installations. No filter or PPD changes. Existing installations are protected. The package is unsigned and unnotarized. Tested package expansion, checksums, real Installer conflict detection and simulated setup and rollback. Installation on a separate clean Mac remains unverified.

## 1.0.0 — 2026-12-22

First community USB printing release for the HP LaserJet Pro M1136 MFP. Includes the tested ARM64 filter, corresponding source, model definition, PPD, installer, guarded removal and read-only diagnostics.

Physical evidence comes from the original installation on macOS 27.2.1 and an M5 MacBook Air. The packaged filter and PPD match those files exactly. A fresh installation has only been simulated. The binary is ad hoc signed and unnotarized. Scanner support is excluded.
