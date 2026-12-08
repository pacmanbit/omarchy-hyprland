-- Keep only your personal keybinding overrides here. Add new bindings with
-- o.bind or replace defaults with o.rebind.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- Rofi / App Launcher (in addition to Omarchy's SUPER+SPACE menu)
o.bind("SUPER + R", "Application Launcher", "rofi -show drun || hyprlauncher")

-- HDR Toggle for gaming (manual toggle instead of auto on fullscreen)
o.bind("SUPER + SHIFT + H", "Toggle HDR (Gaming)", "omarchy-toggle-hdr")

-- Fullscreen / Maximize (swap SUPER+F and SUPER+ALT+F)
o.rebind("SUPER + F", "Full width (Maximize)", hl.dsp.window.fullscreen({ mode = "maximized" }))
o.rebind("SUPER + ALT + F", "Full screen", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
