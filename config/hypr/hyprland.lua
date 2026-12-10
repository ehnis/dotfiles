-- Adapted for CachyOS / Arch Linux
-- See https://wiki.hypr.land/Configuring/Start/

-- extraLuaFiles
local hm_xdg_config_home = os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")
package.path = hm_xdg_config_home .. "/hypr/?.lua;" .. hm_xdg_config_home .. "/hypr/?/init.lua;" .. package.path

pcall(require, "00-init")

-- settings.curve
hl.curve("easeIn", {
  ["points"] = {
    { 0.38, 0.04 },
    { 1, 0.075 }
  },
  ["type"] = "bezier"
})
hl.curve("fade", {
  ["points"] = {
    { 0.165, 0.84 },
    { 0.44, 1 }
  },
  ["type"] = "bezier"
})
hl.curve("woosh", {
  ["points"] = {
    { 0.445, 0.05 },
    { 0, 1 }
  },
  ["type"] = "bezier"
})

-- settings.animation
hl.animation({ ["enabled"] = false, ["leaf"] = "fadePopups" })
hl.animation({ ["bezier"] = "default", ["enabled"] = true, ["leaf"] = "windowsMove", ["speed"] = 5 })
hl.animation({ ["bezier"] = "fade", ["enabled"] = true, ["leaf"] = "windowsIn", ["speed"] = 2, ["style"] = "popin 90%" })
hl.animation({ ["bezier"] = "default", ["enabled"] = true, ["leaf"] = "windows", ["speed"] = 7, ["style"] = "slide" })
hl.animation({ ["bezier"] = "fade", ["enabled"] = true, ["leaf"] = "windowsOut", ["speed"] = 3, ["style"] = "popin 90%" })
hl.animation({ ["bezier"] = "default", ["enabled"] = true, ["leaf"] = "fadeSwitch", ["speed"] = 7 })
hl.animation({ ["bezier"] = "fade", ["enabled"] = true, ["leaf"] = "fadeOut", ["speed"] = 3 })
hl.animation({ ["bezier"] = "fade", ["enabled"] = true, ["leaf"] = "fadeLayers", ["speed"] = 3 })
hl.animation({ ["bezier"] = "easeIn", ["enabled"] = true, ["leaf"] = "fadeLayersOut", ["speed"] = 2 })
hl.animation({ ["bezier"] = "woosh", ["enabled"] = true, ["leaf"] = "workspaces", ["speed"] = 4, ["style"] = "slide" })
hl.animation({ ["bezier"] = "fade", ["enabled"] = true, ["leaf"] = "layers", ["speed"] = 3, ["style"] = "popin 90%" })
hl.animation({ ["bezier"] = "easeIn", ["enabled"] = true, ["leaf"] = "layersOut", ["speed"] = 2, ["style"] = "popin 90%" })

-- settings.bind
-- Open HyprSettings with Super + H
hl.bind("SUPER + D", hl.dsp.exec_cmd("/usr/lib/hyprwhspr/config/hyprland/hyprwhspr-tray.sh record"))
hl.bind("SUPER + H", hl.dsp.exec_cmd("hyprmod"))
hl.bind("code:122", (hl.dsp.exec_cmd [[pactl set-sink-volume @DEFAULT_SINK@ -4096]]))
hl.bind("code:123", (hl.dsp.exec_cmd [[pactl set-sink-volume @DEFAULT_SINK@ +4096]]))
-- Скриншоты через hyprshot
hl.bind("Print", (hl.dsp.exec_cmd [[hyprshot -m region -z --output-folder ~/Pictures]]))
hl.bind("SUPER + Print", (hl.dsp.exec_cmd [[hyprshot -m window -z --output-folder ~/Pictures]]))
hl.bind("SHIFT + Print", (hl.dsp.exec_cmd [[hyprshot -m output -z --output-folder ~/Pictures]]))
hl.bind("SUPER + O", (hl.dsp.exec_cmd [[hyprshot -m region -z --output-folder ~/Pictures]]))
hl.bind("SUPER + ALT + O", (hl.dsp.exec_cmd [[hyprshot -m window -z --output-folder ~/Pictures]]))
hl.bind("SUPER + SHIFT + O", (hl.dsp.exec_cmd [[hyprshot -m output -z --output-folder ~/Pictures]]))

-- OCR (распознавание текста со скриншота, если скрипт лежит в PATH или ~/.local/bin)
hl.bind("MENU", (hl.dsp.exec_cmd [[read-text-hyprland region eng+osd]]))
hl.bind("SUPER + MENU", (hl.dsp.exec_cmd [[read-text-hyprland window eng+osd]]))
hl.bind("SHIFT + MENU", (hl.dsp.exec_cmd [[read-text-hyprland output eng+osd]]))
hl.bind("CTRL + MENU", (hl.dsp.exec_cmd [[read-text-hyprland region rus+osd]]))

-- Скриншоты с редактированием через Satty
hl.bind("CTRL + Print", (hl.dsp.exec_cmd [[hyprshot -z -m region -r d | satty -f -]]))
hl.bind("CTRL + SUPER + Print", (hl.dsp.exec_cmd [[hyprshot -z -m window -r d | satty -f -]]))
hl.bind("CTRL + SHIFT + Print", (hl.dsp.exec_cmd [[hyprshot -z -m output -r d | satty -f -]]))
hl.bind("CTRL + SUPER + O", (hl.dsp.exec_cmd [[hyprshot -z -m region -r d | satty -f -]]))
hl.bind("CTRL + ALT + SUPER + O", (hl.dsp.exec_cmd [[hyprshot -z -m window -r d | satty -f -]]))
hl.bind("CTRL + SHIFT + SUPER + O", (hl.dsp.exec_cmd [[hyprshot -z -m output -r d | satty -f -]]))

-- Базовые приложения
hl.bind("SUPER + CTRL + Q", (hl.dsp.exec_cmd [[kitty]]))
hl.bind("SUPER + period", (hl.dsp.exec_cmd [[[float; move cursor -50% -50%] smile]]))
hl.bind("SUPER + CTRL + R", (hl.dsp.exec_cmd [[save-replay]]))
hl.bind("SUPER + CTRL + V", (hl.dsp.exec_cmd [[rofi -modi clipboard:cliphist-rofi -show clipboard -show-icons]]))

-- Зум курсора
hl.bind("SUPER + ALT + mouse_down", (hl.dsp.exec_cmd [[hyprctl eval "hl.config({ cursor = { zoom_factor = $(hyprctl getoption cursor:zoom_factor | grep float | awk '{print $2 + 1}') } })"]]))
hl.bind("SUPER + ALT + mouse_up", (hl.dsp.exec_cmd [[hyprctl eval "hl.config({ cursor = { zoom_factor = $(hyprctl getoption cursor:zoom_factor | grep float | awk '{if ($2 >= 2) {print $2 - 1} else {print 1}}') } })"]]))
hl.bind("SUPER + CTRL + mouse_down", (hl.dsp.exec_cmd [[hyprctl eval "hl.config({ cursor = { zoom_factor = $(hyprctl getoption cursor:zoom_factor | grep float | awk '{print $2 + 100}') } })"]]))
hl.bind("SUPER + CTRL + mouse_up", (hl.dsp.exec_cmd [[hyprctl eval "hl.config({ cursor = { zoom_factor = $(hyprctl getoption cursor:zoom_factor | grep float | awk '{if ($2 >= 101) {print $2 - 100} else {print 1}}') } })"]]))

-- Управление окнами
hl.bind("SUPER + CTRL + C", (hl.dsp.exec_cmd [[hyprctl kill]]))
hl.bind("SUPER + ALT + CTRL + C", (hl.dsp.exec_cmd [[hypr-kill-cgroup]]))
hl.bind("SUPER + I", (hl.dsp.exec_cmd [[toggle-restriction]]))
hl.bind("SUPER + F2", (hl.dsp.exec_cmd [[sheesh.sh]]))
hl.bind("SUPER + H", (hl.dsp.exec_cmd [[killall -SIGUSR1 waybar]]))
hl.bind("SUPER + L", (hl.dsp.exec_cmd [[hyprlock]]))
hl.bind("SUPER + Q", (hl.dsp.exec_cmd [[kitty]]))
hl.bind("SUPER + Z", (hl.dsp.exec_cmd [[zen-browser || zen || zen-twilight]]))
hl.bind("SUPER + B", (hl.dsp.exec_cmd [[kitty -e btop]]))
hl.bind("SUPER + M", (hl.dsp.exec_cmd [[wlogout -b 2 -L 500px -R 500px -c 30px -r 30px]]))
hl.bind("SUPER + E", (hl.dsp.exec_cmd [[env GTK_THEME=Fluent-Dark nemo]]))
hl.bind("ALT + R", (hl.dsp.submap 'passthrough'))
hl.bind("SUPER + C", (hl.dsp.window.close()))
hl.bind("SUPER + CTRL + F", (hl.dsp.window.fullscreen_state {internal = 0, client = 3}))
hl.bind("SUPER + V", (hl.dsp.window.float()))
hl.bind("SUPER + P", (hl.dsp.window.pseudo()))
hl.bind("SUPER + J", (hl.dsp.layout 'togglesplit'))
hl.bind("SUPER + F", (hl.dsp.window.fullscreen()))
hl.bind("SUPER + left", (hl.dsp.focus { direction = 'l' }))
hl.bind("SUPER + right", (hl.dsp.focus { direction = 'r' }))
hl.bind("SUPER + up", (hl.dsp.focus { direction = 'u' }))
hl.bind("SUPER + down", (hl.dsp.focus { direction = 'd' }))
-- Воркспейсы
for i = 1, 9 do
  hl.bind("SUPER + " .. i, (smw.workspace(tostring(i))))
  hl.bind("SUPER + SHIFT + " .. i, (smw.move_to_workspace(tostring(i))))
end
hl.bind("SUPER + 0", (smw.workspace('10')))
hl.bind("SUPER + SHIFT + 0", (smw.move_to_workspace('10')))

hl.bind("SUPER + S", (hl.dsp.workspace.toggle_special 'magic'))
hl.bind("SUPER + SHIFT + S", (smw.move_to_workspace 'special:magic'))
hl.bind("SUPER + mouse_down", (smw.workspace 'e+1'))
hl.bind("SUPER + mouse_up", (smw.workspace 'e-1'))

-- Rofi меню (по нажатию на Win / Super)
hl.bind("SUPER + CTRL + SUPER_L ", (hl.dsp.exec_raw [[rofi -show run]]), { ["release"] = true })
hl.bind("SUPER + SUPER_L", (hl.dsp.exec_raw [[pkill rofi || rofi -show drun]]), { ["release"] = true })

-- Мышь
hl.bind("SUPER + mouse:272", (hl.dsp.window.drag()), { ["mouse"] = true })
hl.bind("SUPER + mouse:273", (hl.dsp.window.resize()), { ["mouse"] = true })

-- settings.config
hl.config({
  ["animations"] = {
    ["enabled"] = true,
    ["workspace_wraparound"] = false
  },
  ["binds"] = {
    ["scroll_event_delay"] = 50
  },
  ["cursor"] = {
    ["no_hardware_cursors"] = false,
    ["zoom_disable_aa"] = true
  },
  ["debug"] = {
    ["disable_logs"] = true,
    ["enable_stdout_logs"] = false,
    ["full_cm_proto"] = true
  },
  ["decoration"] = {
    ["blur"] = {
      ["brightness"] = 0.8,
      ["enabled"] = true,
      ["ignore_opacity"] = true,
      ["noise"] = 0,
      ["passes"] = 4,
      ["popups"] = true,
      ["popups_ignorealpha"] = 0,
      ["size"] = 10,
      ["vibrancy"] = 0
    },
    ["rounding"] = 0
  },
  ["dwindle"] = {
    ["preserve_split"] = true
  },
  ["ecosystem"] = {
    ["enforce_permissions"] = false
  },
  ["general"] = {
    ["allow_tearing"] = false,
    ["border_size"] = 0,
    ["gaps_in"] = 0,
    ["gaps_out"] = 1,
    ["layout"] = "dwindle"
  },
  ["gestures"] = {
    ["workspace_swipe_cancel_ratio"] = 0.1,
    ["workspace_swipe_create_new"] = true,
    ["workspace_swipe_direction_lock"] = false,
    ["workspace_swipe_distance"] = 1000,
    ["workspace_swipe_forever"] = true,
    ["workspace_swipe_invert"] = true
  },
  ["input"] = {
    ["accel_profile"] = "flat",
    ["follow_mouse"] = 1,
    ["kb_layout"] = "us,ru",
    ["kb_options"] = "grp:alt_shift_toggle",
    ["repeat_delay"] = 200,
    ["repeat_rate"] = 35,
    ["sensitivity"] = 0.2,
    ["touchdevice"] = {
      ["enabled"] = true
    },
    ["touchpad"] = {
      ["clickfinger_behavior"] = true,
      ["disable_while_typing"] = false,
      ["natural_scroll"] = true,
      ["scroll_factor"] = 0.5,
      ["tap_to_click"] = true
    }
  },
  ["misc"] = {
    ["animate_manual_resizes"] = false,
    ["animate_mouse_windowdragging"] = false,
    ["background_color"] = "0x000000",
    ["disable_hyprland_logo"] = true,
    ["disable_watchdog_warning"] = true,
    ["enable_anr_dialog"] = false,
    ["enable_swallow"] = false,
    ["force_default_wallpaper"] = 2,
    ["swallow_exception_regex"] = "^(ncspot)$",
    ["swallow_regex"] = "^(kitty|lutris|bottles|alacritty)$",
    ["vrr"] = 0
  },
  ["xwayland"] = {
    ["force_zero_scaling"] = true
  }
})

-- settings.gesture
hl.gesture({
  ["action"] = "workspace",
  ["direction"] = "horizontal",
  ["fingers"] = 3
})

-- settings.layer_rule
hl.layer_rule({
  ["blur"] = true,
  ["blur_popups"] = true,
  ["ignore_alpha"] = 0.2,
  ["match"] = {
    ["namespace"] = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$"
  },
  ["name"] = "noctalia",
  ["no_anim"] = true
})
hl.layer_rule({
  ["blur"] = true,
  ["match"] = {
    ["namespace"] = ".*"
  }
})
hl.layer_rule({
  ["blur_popups"] = true,
  ["match"] = {
    ["namespace"] = ".*"
  }
})
hl.layer_rule({
  ["ignore_alpha"] = 0.9,
  ["match"] = {
    ["namespace"] = "selection"
  },
  ["no_anim"] = true
})
hl.layer_rule({
  ["match"] = {
    ["namespace"] = "hyprpicker"
  },
  ["no_anim"] = true
})
hl.layer_rule({
  ["ignore_alpha"] = 0,
  ["match"] = {
    ["namespace"] = "^(corner0|overview|indicator0|launcher|quicksettings|swaync-control-center|rofi)$"
  }
})
hl.layer_rule({
  ["animation"] = "popin 90%",
  ["match"] = {
    ["namespace"] = "^(rofi|logout_dialog)$"
  }
})

-- settings.monitor (Ваши 3 монитора с точными герцовками)
hl.monitor({
  ["mode"] = "1920x1080@165",
  ["output"] = "DP-1",
  ["position"] = "0x0",
  ["scale"] = 1
})
hl.monitor({
  ["mode"] = "1920x1080@60",
  ["output"] = "HDMI-A-2",
  ["position"] = "1920x0",
  ["scale"] = 1
})
hl.monitor({
  ["mode"] = "1280x1024@75",
  ["output"] = "DP-2",
  ["position"] = "-1280x0",
  ["scale"] = 1
})

-- Автозапуск приложений при старте
hl.on("hyprland.start", (function ()
  hl.exec_cmd [[bash -c "sleep 2 && throne --silent"]]
  hl.exec_cmd [[gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark']]	
  hl.exec_cmd [[/usr/lib/polkit-kde-authentication-agent-1]]
  hl.exec_cmd [[kbuildsycoca6]]
  hl.exec_cmd [[wl-paste --watch cliphist store]]
  hl.exec_cmd [[noctalia]]
  hl.exec_cmd [[ayugram-desktop || AyuGram]]
  hl.exec_cmd [[discord]]
  hl.exec_cmd [[steam -silent]]
  hl.exec_cmd [[bash -c "sleep 2 && openrgb -d 0 -c 000000"]]
end
))

-- settings.permission (Системные пути Arch/CachyOS)
hl.permission({
  ["binary"] = "/usr/bin/hyprpicker",
  ["mode"] = "allow",
  ["type"] = "screencopy"
})
hl.permission({
  ["binary"] = "/usr/bin/wayvr",
  ["mode"] = "allow",
  ["type"] = "screencopy"
})
hl.permission({
  ["binary"] = "/usr/bin/grim",
  ["mode"] = "allow",
  ["type"] = "screencopy"
})
hl.permission({
  ["binary"] = "/usr/bin/hyprlock",
  ["mode"] = "allow",
  ["type"] = "screencopy"
})
hl.permission({
  ["binary"] = "/usr/lib/xdg-desktop-portal-hyprland",
  ["mode"] = "allow",
  ["type"] = "screencopy"
})

-- settings.window_rule
-- settings.window_rule
hl.window_rule({
  ["match"] = { ["class"] = ".*" },
  ["suppress_event"] = "maximize"
})
hl.window_rule({
  ["float"] = true,
  ["move"] = "100%-w-20 100%-h-20",
  ["match"] = { ["class"] = ".*(smile|Smile|it.mijorus.smile).*" }
})
hl.window_rule({
  ["float"] = true,
  ["match"] = { ["title"] = "Извлечённый текст" }
})
hl.window_rule({
  ["match"] = { ["class"] = "polkit-mate-authentication-agent-1" },
  ["no_max_size"] = true,
  ["pin"] = true
})
hl.window_rule({
  ["match"] = { ["title"] = "^(QDiskInfo|MainPicker)$" },
  ["opacity"] = "1.0 override 1.0 override"
})
hl.window_rule({
  ["match"] = { ["class"] = "^(thunderbird|spotify|org.prismlauncher.PrismLauncher|mpv|org.qbittorrent.qBittorrent|die)$" },
  ["opaque"] = true
})
hl.window_rule({
  ["float"] = true,
  ["match"] = { ["class"] = "steam", ["title"] = "negative:Steam" }
})
hl.window_rule({
  ["workspace"] = "21 silent",
  ["match"] = {
    ["class"] = "^(.*[aA]yu[gG]ram.*|.*[tT]elegram.*|vesktop|discord|discord-canary)$"
  }
})
hl.window_rule({
  ["fullscreen_state"] = "0 3",
  ["match"] = { ["class"] = "firefox", ["title"] = "^(.*Discord.* — Mozilla Firefox.*)$" }
})
hl.window_rule({
  ["match"] = { ["class"] = "^(nemo|Nemo)$" },
  ["opacity"] = "0.85 override 0.85 override"
})

-- submaps.passthrough
hl.define_submap("passthrough", function()
  hl.bind("escape", (hl.dsp.submap('reset')))
end)

-- startup DBus интеграция
hl.on("hyprland.start", function()
  hl.exec_cmd("dbus-update-activation-environment --systemd DISPLAY HYPRLAND_INSTANCE_SIGNATURE WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE && systemctl --user stop hyprland-session.target && systemctl --user start hyprland-session.target")
end)

-- shutdown
hl.on("hyprland.shutdown", function()
  os.execute("systemctl --user stop hyprland-session.target && sleep 0.1")
end)

-- HyprMod managed settings
require("hyprland-gui")
