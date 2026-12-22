# Compatibility

Only the **HP LaserJet Pro M1136 MFP** over USB is targeted. Similar product numbers and support in upstream software do not establish compatibility.

| Component | Status |
| --- | --- |
| MacBook Air M5, Apple Silicon, macOS 27.2.1 build 26B131 | Physical print test with the original filter and PPD |
| A4, single-sided, 600 × 600 dpi | Physically tested |
| Normal text and Dark two-page PDF | Owner confirmed clear output |
| Letter, Draft (Toner Save) | Conversion tested without paper |
| Other Apple Silicon processors, other 27.2–27.x versions | Untested |
| Intel, earlier macOS, macOS 28 and later | Installer declines |
| Duplex, network, AirPrint, other printers, scanning | Unsupported in this release |

The filter accepts 8-bit black-channel CUPS raster data. A4 is the default. Use Letter only when that size is loaded. The printer definition does not offer borderless printing.
