-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/configuring/core/autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:

hl.on("hyprland.start", function ()
  -- hl.exec_cmd("waybar")
  hl.exec_cmd("quickshell -c dragonshell")
  hl.exec_cmd("mako")
  hl.exec_cmd("hyprpaper")
  hl.exec_cmd("systemctl --user start hyprpolkitagent")
  hl.exec_cmd("wl-paste --type text --watch cliphist store")
  hl.exec_cmd("wl-paste --type image --watch cliphist store")
  hl.exec_cmd("hypridle")
  hl.exec_cmd("awww-daemon && awww img /home/gondragon/Imágenes/Wallpapers/wallhaven-5y5jp1-retocada.png")
end)

hl.config({ misc = { allow_session_lock_restore = true } })