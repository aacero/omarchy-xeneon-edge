# Security

## Reporting a vulnerability

Please report security issues privately through GitHub's **Report a vulnerability** feature instead of opening a public issue.

## Execution model

Omarchy plugins execute as unsandboxed user code. This plugin does not cross a privilege boundary, access credentials, or make network requests. Its controller invokes local display/input tools (`hyprctl`, optional `ddcutil`, `zenity`, and `notify-send`) and stores non-sensitive touch state in `~/.config/xeneon-edge/settings`.
