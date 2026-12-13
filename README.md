# CyberOS v2.00 (R36SX V2.6 and V2.7 / HiChip HC16xx)

A custom cyberdeck OS, launcher, and **USB PC-control suite** for the **R36SX V2.7** (HiChip HC16xx, MIPS32r2, stock `4.4.186-release` kernel) running **Debian 12.15 (`mipsel`)**.

---

## Star Feature: Full PC Control over USB-C (OTG)

Plug the R36SX into your PC via the **OTG** USB-C port while CyberOS is running—no Wi-Fi dongle or SD card removal required:

- **Live Debian 12 Root Shell (`r36_shell.py`):** Drops straight into a `debian12#` bash prompt over USB (`18d1:4e22`) using `tfusbd` + `tfmtp` vendor MTP commands (`0x9A00–0x9A04`).
- **Live Screen Stream & Keyboard Control (`r36_live.py`):** Streams the `640x480` `/dev/fb0` display to a desktop window and maps your PC keyboard (Arrows, Enter, Esc/Backspace, Space, Tab, Q/E) to console buttons via `tfkey`.
- **USB File Transfer & Screenshots:** Push/pull files (`put`, `get`) and capture PNG screenshots (`shot`) directly over USB.
- **Desktop Launchers:** One-click `CyberOS_Live.sh` and `CyberOS_Shell.sh` scripts.

---

## On-Device Features

- **CyberOS Launcher (`cyberos`):** Native `640x480` FreeType + `driver.so` UI with a 3x2 tile grid, hostname `r36sx`, and custom boot splash (`xgame-logo.bmp`).
- **Live Top Status Bar:** Displays **`[PC LINK]`** when USB control is active alongside live **battery % / charging status** (`BAT` / `CHG` via `/dev/check_adc1` & `/dev/check_adc5`).
- **Graphical UI Settings (`@settings`):**
  - **Brightness slider** (`10%–100%` live via `/dev/backlight`, saved across reboots)
  - **4 Color Themes** (`Phosphor green`, `Amber CRT`, `Ice blue`, `Magenta`)
  - **Boot Target** toggle, **Reboot**, and **Poweroff**
- **Auto-Mounted Debian 12.15 (`debian12.img`):** Mounted read/write at boot via `fuse-ext2` (`-o rw+`) with `Terminal`, `TinyMC`, and `Debian 12` tiles.

---

## Quick Usage (Linux PC)

```bash
# Open a live Debian 12 shell on the R36SX over USB-C OTG:
sudo python3 ~/r36_shell.py

# Run a single Debian 12 or Buildroot command:
sudo python3 ~/r36_shell.py deb "cat /etc/debian_version"
sudo python3 ~/r36_shell.py sh "uname -a"

# Push / pull files or take a screenshot:
sudo python3 ~/r36_shell.py put local_file /mnt/sdcard/remote_file
sudo python3 ~/r36_shell.py get /mnt/sdcard/remote_file local_file
sudo python3 ~/r36_shell.py shot screen.png

# Open the live screen viewer + PC keyboard controller:
sudo python3 ~/r36_live.py
