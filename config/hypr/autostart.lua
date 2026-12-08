-- Extra autostart processes.
-- o.launch_on_start("my-service")

-- On non-native Omarchy systems (portable ~/.local/share/omarchy install),
-- start the desktop shell manually if systemd/uwsm doesn't manage it.
local native = io.open("/usr/share/omarchy/shell/shell.qml", "r")
if native then
  native:close()
else
  hl.exec_cmd("killall waybar 2>/dev/null || true")
  hl.exec_cmd("omarchy-launch-shell")
end
