---
name: xeneon-edge
description: Control and troubleshoot a Corsair XENEON EDGE touchscreen used as a secondary monitor on Omarchy/Hyprland. Use for touch mapping, touch enable/disable, display brightness, DPMS power, orientation, workspace movement, status, setup, and the graphical control menu.
---

# XENEON EDGE Control

Use `scripts/xeneon-edge` from this plugin root. It auto-detects the monitor by the EDID model `XENEON EDGE` and the USB touch device, preferring `wch.cn-touchscreen-1`.

Start read-only with:

```bash
scripts/xeneon-edge status
```

Commands:

- `apply`: map and enable touch on the XENEON output.
- `touch on|off|toggle`: control only the digitizer.
- `brightness get|up|down|0..100`: use DDC/CI when supported.
- `power on|off|toggle`: control monitor DPMS through Hyprland.
- `rotate normal|left|right|inverted`: rotate display and touch together.
- `workspace <number>`: move a workspace to the XENEON.
- `menu`: open the Zenity control panel.
- `doctor`: print actionable diagnostics.
- `install`: add persistent Hyprland integration and a desktop entry.
- `uninstall`: remove only files and config lines owned by this plugin.

After persistent Hyprland changes, run `hyprctl reload` and `hyprctl configerrors`. Do not claim physical brightness support unless `ddcutil getvcp 10` succeeds.
