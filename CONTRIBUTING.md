# Contributing

Use a branch. Keep upstream files unchanged unless a patch is documented with provenance and licensing. Contributions must be compatible with GPL v2. Keep raw USB identifiers and user documents out of commits.

Run `sh tests/smoke.sh` on a compatible Mac with Command Line Tools. It regenerates the PPD, builds from source and exercises two-page PDF conversion without a printer. Run `python3 tests/sandbox.py` for simulated setup and removal. The simulation rewrites a temporary copy of the scripts and substitutes local commands. Neither test verifies real administrator prompts or hardware.

Report the model, chip, OS build, paper, quality and actual physical result separately. Never test installation over a working queue. Changes to release files require a version bump, updated hashes and another hardware test.

For release engineering, stage reviewed files and run `python3 scripts/package.py` from a Git checkout. The script uses the index, normalized timestamps and uncompressed ZIP records to avoid differences between host compression libraries. The artifact includes source and build scripts. Repository metadata, issue templates, workflows and releases/ are excluded. Check the output against releases/SHA256SUMS. Only the v1.0.0 tag in the original repository can trigger the included publishing workflow.
