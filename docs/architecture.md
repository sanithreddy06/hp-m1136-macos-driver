# From PDF to paper

```mermaid
flowchart LR
  A[Mac app] --> B[CUPS queue]
  B --> C[Apple PDF to raster]
  C --> D[rastertoxqx]
  D --> E[Apple USB backend]
  E --> F[HP M1136]
```

The model definition selects a single 600 dpi grayscale raster path. The C adapter validates raster dimensions, stride, color space and resolution. It applies a 4 × 4 ordered threshold matrix, packs black pixels into bits and aligns each row to 128 pixels. Height selects A4 or Letter. Dark raises PJL density from 3 to 5. Draft requests EconoMode.

The upstream page writer uses JBIG compression inside XQX. This revision already sets MX to zero. See [OpenPrinting issue 6](https://github.com/OpenPrinting/foo2zjs/issues/6) for M1136-specific output corruption with other settings. The compiled filter writes printer data to stdout and page accounting to stderr. It does not open the USB device itself.

The prebuilt filter SHA-256 is `8407353cf668f2a8d427763f662a8ead0ebe7a4369daa278ab5df5f5a3c0e8bd`. The PPD SHA-256 is `13609e79d10fab13fb1fda79f0cd3324b30aa82a1e01b2a84a9b3d0679f06af4`.
