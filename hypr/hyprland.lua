---@module 'hl'

--## VARIABLES ###

mainMod = "SUPER"
menu = [[bash -c 'qs ipc call appLauncher_$(hyprctl monitors -j | jq -r ".[] | select(.focused) | .name") toggleAppLauncher']]
terminal = "kitty"
fileManager = "luciole"

require("autostart")
require("monitors")
-- optional and gitignored: hypr/monitors_local.lua (copy monitors_local.lua.example) adds this machine's own monitors, e.g. a laptop
pcall(require, "monitors_local")
-- This machine's own file, hosts/<hostname>.lua (committed; see hosts/Pawtix.lua). No file = the shared defaults.
-- Loaded without pcall once found, so a mistake in it shows up instead of being skipped silently.
do
    local f = io.open("/etc/hostname", "r")
    hostName = f and (f:read("*l") or ""):gsub("%s+", "") or ""
    if f then f:close() end
    if hostName ~= "" and package.searchpath("hosts." .. hostName, package.path) then
        require("hosts." .. hostName)
    end
end
require("env")
require("look_and_feel")
require("inputs")
require("binds")
require("windowrules")
-- Win95 window frames (hyprbars + imgborders plugins); never allowed to break the rest of the config
pcall(require, "plugins")
