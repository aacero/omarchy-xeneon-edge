#!/usr/bin/env bash
set -euo pipefail

TEST_ROOT="$(mktemp -d)"
trap 'rm -rf -- "$TEST_ROOT"' EXIT
export HOME="$TEST_ROOT/home"
export XDG_CONFIG_HOME="$HOME/.config"
export XENEON_EDGE_LIB_ONLY=1
mkdir -p "$HOME"

# The source path is resolved from this test's location at runtime.
# shellcheck disable=SC1091
source "$(dirname -- "$0")/../scripts/xeneon-edge"

expect_reject() {
  local function="$1" value="$2"
  if "$function" "$value"; then
    printf 'expected %s to reject: %q\n' "$function" "$value" >&2
    exit 1
  fi
}

# Device metadata must never become executable Lua syntax.
expect_reject valid_output_name 'DP-1"); os.execute("touch /tmp/pwned") --'
expect_reject valid_output_name $'DP-1\nreturn true'
expect_reject valid_touch_name 'touch"; error("injected") --'
expect_reject valid_touch_name 'touch\device'
[[ "$(lua_string 'safe-device')" == '"safe-device"' ]]
[[ "$(lua_string 'quoted"device\path')" == '"quoted\"device\\path"' ]]

# Display fields are bounded and shape checked before reaching hyprctl eval.
valid_mode '2560x720@60.266'
expect_reject valid_mode '2560x720@60); os.execute("id")'
valid_position=-32768x32768
valid_position "$valid_position"
expect_reject valid_position '0x0,transform,exec'
valid_scale '2'
expect_reject valid_scale '2; os.execute("id")'
expect_reject valid_scale '99'

# State writes use a private directory, restrictive file mode, and typed format.
write_touch_state true
[[ "$(stat -Lc '%a' "$STATE_DIR")" == 700 ]]
[[ "$(stat -Lc '%a' "$STATE_FILE")" == 600 ]]
[[ "$(touch_enabled)" == true ]]
write_touch_state false
[[ "$(touch_enabled)" == false ]]
[[ "$(find "$STATE_DIR" -maxdepth 1 -name '.settings.tmp.*' -print -quit)" == "" ]]

# Pre-planted symlinks and oversized/invalid state are refused.
rm -f -- "$STATE_FILE"
ln -s /etc/passwd "$STATE_FILE"
if (touch_enabled >/dev/null 2>&1); then
  printf 'symlink settings file was accepted\n' >&2
  exit 1
fi
rm -f -- "$STATE_FILE"
printf 'ENABLED=maybe\n' > "$STATE_FILE"
chmod 600 "$STATE_FILE"
if (touch_enabled >/dev/null 2>&1); then
  printf 'invalid typed state was accepted\n' >&2
  exit 1
fi
printf '%0200d' 0 > "$STATE_FILE"
if (touch_enabled >/dev/null 2>&1); then
  printf 'oversized state was accepted\n' >&2
  exit 1
fi
rm -f -- "$STATE_FILE"
rm -rf -- "$STATE_DIR"
ln -s "$TEST_ROOT" "$STATE_DIR"
if (ensure_state_dir >/dev/null 2>&1); then
  printf 'symlink state directory was accepted\n' >&2
  exit 1
fi

printf 'security tests passed\n'
