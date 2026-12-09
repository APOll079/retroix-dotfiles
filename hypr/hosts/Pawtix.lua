---@module 'hl'
-- =========================
-- HOST: Pawtix (the Lenovo laptop)
-- hyprland.lua loads hosts/<hostname>.lua right after monitors.lua, so everything that differs per machine lives
-- in one file per machine and the shared files stay the same everywhere. A machine without a file here (the
-- desktop) runs the shared defaults. Globals this file may set: mainMonitor, topMonitor (binds.lua),
-- inputSensitivity (inputs.lua), hostStartup (autostart.lua, run after the shared start-up).
-- =========================

mainMonitor = "eDP-1"  -- workspaces 1-4 live here (binds.lua)
topMonitor = nil       -- no second screen: workspace 11 goes nowhere special

hl.monitor({
    output   = "eDP-1",
    mode     = "preferred",
    position = "0x0",
    scale    = 1
})

-- Touchpad: a little faster than the desktop mouse's -0.5
inputSensitivity = 0.05

-- Audio: there are no dinit user services for pipewire here; this script starts
-- pipewire -> wireplumber -> pipewire-pulse in order (it lives outside the repo, in /usr/local/bin)
hostStartup = {
    "/usr/local/bin/start-pipewire",
    "sh -c 'sleep 5; pavucontrol'"
}
