-- Extra autostart processes.
-- o.launch_on_start("my-service")

-- Ensure DP-1 (when present) is focused and XWayland primary on login
hl.on("hyprland.start", function()
  if hl.get_monitor("DP-1") then
    hl.dispatch(hl.dsp.focus({ monitor = "DP-1" }))
    hl.exec_cmd("xrandr --output DP-1 --primary 2>/dev/null || true")
  end
end)

-- On non-native Omarchy systems (portable ~/.local/share/omarchy install),
-- start the desktop shell manually if systemd/uwsm doesn't manage it.
local native = io.open("/usr/share/omarchy/shell/shell.qml", "r")
if native then
  native:close()
else
  hl.exec_cmd("killall waybar 2>/dev/null || true")
  hl.exec_cmd("omarchy-launch-shell")
end
