# Panasonic DP-8020E Native Linux CUPS Driver (GDI / JBIG1)

Open-source native Linux CUPS filter and PPD for the **Panasonic DP-8020E** multifunction GDI printer (and compatible WORKiO GDI models such as DP-8016P / DP-8020P / DP-1520P / DP-1820E).

No Wine, no virtual machines, and no proprietary Windows binaries required.

## Supported Features
- **Network printing** via LPD (`lpd://<PRINTER_IP>/lp`, port 515) or USB
- **Paper sizes:** A4, A3, A5, B4 (JIS), Letter
- **Automatic Duplex** (Long Edge & Short Edge)
- **Resolutions:** 600 DPI and 400 DPI
- **Paper trays:** Auto, Tray 1, Tray 2, Tray 3, Manual Bypass
- **Multi-page & dense graphics** support via 2048-byte chunked JBIG1 (ITU-T T.82) framing

## Quick Installation (Debian / Ubuntu / Linux Mint)

```bash
chmod +x installa.sh
./installa.sh
```

The installer will automatically install `jbigkit-bin`, `poppler-utils`, and `python3-pil`, copy the CUPS filter and PPD, and ask for your printer's IP address.

## License
MIT License — free to use, modify, and distribute.
