-- Managed by the Corsair XENEON EDGE plugin.
-- The USB touch controller is separate from the video output, so bind it explicitly.
local output = "DP-1"
local touch = "wch.cn-touchscreen-1"
local enabled = true
local settings = os.getenv("HOME") .. "/.config/xeneon-edge/settings"
local file = io.open(settings, "r")
if file then
  for line in file:lines() do
    local key, value = line:match("^([A-Z]+)=(.*)$")
    value = value and value:gsub("^'", ""):gsub("'$", "")
    if key == "OUTPUT" then output = value end
    if key == "TOUCH" then touch = value end
    if key == "ENABLED" then enabled = value ~= "false" end
  end
  file:close()
end
hl.device({ name = touch, output = output, enabled = enabled })
