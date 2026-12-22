# Removal and recovery

Download and extract the [source and tools ZIP](https://github.com/sanithreddy06/hp-m1136-macos-driver/releases/download/v1.1.1/hp-m1136-macos-driver-1.1.1-arm64.zip). Keep the extracted folder together. Finish printing, then double-click **Uninstall M1136.command**. A Terminal window will ask for confirmation. Type **REMOVE** only if you want to remove this queue. If macOS blocks the shortcut, keep security protections enabled and review the source and the [installation guide](installation.md) before proceeding.

## How removal works

The PKG uses the same community-v1 receipt as the ZIP. The equivalent command from the project folder is `sh scripts/uninstall.sh`. Administrator privileges remove the two project files. The script checks the root-owned receipt, filter digest, queue UUID, PPD digest and other printer definitions. It refuses changed installations and pending jobs. It removes the queue through CUPS and uses rmdir only on an empty project directory.

A legacy or manually installed HP_M1136 queue has no receipt. Leave it in place. Do not delete another installation to make the installer pass.

If setup stops before registration, an intact pending receipt with no queue or PPD permits cleanup through the removal script. If registration succeeded but receipt finalization failed, first confirm in Printers & Scanners that this run created the new unshared HP_M1136 queue. Only then remove that queue through System Settings and retry the removal script. If the receipt is missing or the filter changed, stop and inspect the files with an administrator. Never remove /Library/Printers, other queues or the system CUPS configuration.

After successful removal check Printers & Scanners. To reinstall, use the verified ZIP and the normal instructions. No system-wide restore is required.
