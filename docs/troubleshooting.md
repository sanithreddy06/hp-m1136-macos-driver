# Troubleshooting

In the extracted source and tools folder, double-click **Diagnose M1136.command** or run `sh scripts/diagnose.sh`. It reads system and queue state without printing. Review output privately before sharing.

| Symptom | Check |
| --- | --- |
| No M1136 in USB list | Power, data cable, adapter, unlocked Mac and accessory approval. Try a direct port. |
| USB present but discovery fails | Wait for startup, disconnect duplicate units and retry after CUPS sees the device. Discovery expects a model-specific USB URI. |
| Existing files or queue | Stop and identify the owner. A working manual installation does not need migration. |
| Filter failed | Check PPD validation, signature and file permissions. For a blocked download, use the documented source build on a clean installation. |
| Job remains paused | Check paper and printer lights, then resume in Print Center. |
| Wrong margins | Match document size, print dialog and tray. A4 is the default. |
| Blank or garbled print | Stop further jobs. Confirm the exact model, filter hash, 600 dpi and correct PPD. File a redacted issue. |

Do not reset the printing system. Do not submit USB serial numbers, job names, private documents or full system logs.
