# Security

## Reporting a vulnerability

Please report security issues privately through GitHub's **Report a vulnerability** feature instead of opening a public issue.

## Execution model

Omarchy plugins execute as unsandboxed user code. This plugin does not use `sudo`, access credentials, or make network requests. Its controller invokes local display/input tools (`hyprctl`, optional `ddcutil`, `zenity`, and `notify-send`) and stores non-sensitive touch state in `~/.config/xeneon-edge/settings`.

The optional standalone installer changes only plugin-owned files and one clearly marked Hyprland include. It runs only when the user explicitly invokes `scripts/install`.
