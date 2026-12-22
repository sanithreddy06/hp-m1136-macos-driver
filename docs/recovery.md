# Removal and recovery

For a PKG installation, download and extract the matching ARM64 ZIP to obtain the removal script. The PKG uses the same community-v1 receipt as the ZIP. Finish all pending jobs and stop sending new ones. From the extracted project folder run `sh scripts/uninstall.sh`. Type REMOVE only after reviewing the prompt. Administrator privileges remove the two project files. The script checks the root-owned receipt, filter digest, queue UUID, PPD digest and other printer definitions. It refuses changed installations and pending jobs. It removes the queue through CUPS and uses rmdir only on an empty project directory.

A legacy or manually installed HP_M1136 queue has no receipt. Leave it in place. Do not delete another installation to make the installer pass.

If setup stops before registration, an intact pending receipt with no queue or PPD permits cleanup through the removal script. If registration succeeded but receipt finalization failed, first confirm in Printers & Scanners that this run created the new unshared HP_M1136 queue. Only then remove that queue through System Settings and retry the removal script. If the receipt is missing or the filter changed, stop and inspect the files with an administrator. Never remove /Library/Printers, other queues or the system CUPS configuration.

After successful removal check Printers & Scanners. To reinstall, use the verified ZIP and the normal instructions. No system-wide restore is required.
