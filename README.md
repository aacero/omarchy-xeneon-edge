# Corsair XENEON EDGE Control for Omarchy

An Omarchy Shell plugin that makes the Corsair XENEON EDGE work properly as a touchscreen secondary display. It auto-detects the XENEON output and its separate USB digitizer, maps touch to the correct monitor, and provides controls for touch, brightness, power, orientation, and workspaces.

## Features

- Automatically maps the USB touchscreen to the XENEON EDGE output
- Reapplies the mapping when the Omarchy Shell plugin loads
- Enables, disables, or toggles touch input
- Controls hardware brightness over DDC/CI when supported
- Toggles display power through Hyprland DPMS
- Rotates the display and touch mapping together
- Moves a chosen workspace to the secondary display
- Provides status and hardware diagnostics
- Includes a graphical Zenity control menu and shell IPC actions

## Requirements

- Omarchy Quattro with Hyprland and Omarchy Shell plugin support
- `bash`, `jq`, `hyprctl`, `zenity`, and `notify-send`
- `ddcutil` for hardware brightness control (optional)
- A connected Corsair XENEON EDGE and its USB touchscreen cable

Install optional brightness support with:

```bash
omarchy pkg add ddcutil
```

## Installation

```bash
omarchy plugin add https://github.com/amitcpatel/omarchy-xeneon-edge.git --enable --yes
```

Enabling the plugin applies the touch mapping. It does not require `sudo`, install a daemon, or overwrite Hyprland configuration.

## Usage

Open the graphical controls:

```bash
omarchy-shell shell summon io.github.amitcpatel.xeneon-edge '{}'
```

Or use the controller directly from the installed plugin:

```bash
~/.config/omarchy/plugins/io.github.amitcpatel.xeneon-edge/scripts/xeneon-edge status
~/.config/omarchy/plugins/io.github.amitcpatel.xeneon-edge/scripts/xeneon-edge touch toggle
~/.config/omarchy/plugins/io.github.amitcpatel.xeneon-edge/scripts/xeneon-edge brightness up
~/.config/omarchy/plugins/io.github.amitcpatel.xeneon-edge/scripts/xeneon-edge power toggle
```

Run `scripts/xeneon-edge doctor` for display, USB, DDC/CI, and Hyprland diagnostics.

## Removal

```bash
omarchy plugin remove io.github.amitcpatel.xeneon-edge --yes
```

The plugin stores only control state in `~/.config/xeneon-edge/settings`. You may remove that file separately if you do not want to retain your last touch state.

## Privacy and security

The plugin runs locally and makes no network requests. It invokes `hyprctl` for input/display control, `ddcutil` for optional monitor brightness, and desktop notification/menu tools. Omarchy plugins execute as unsandboxed user code; review the source before installation.

## Standalone mode

The included `scripts/install` helper is an optional, explicitly invoked compatibility path for users who want the `xeneon-edge` command outside Omarchy Shell. It adds an isolated Hyprland include and desktop entry; `scripts/uninstall` removes only those plugin-owned integration files.

## License

MIT
