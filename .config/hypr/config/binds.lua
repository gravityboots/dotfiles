-- binds.lua
-- All keybindings.
-- Numbered "-- N. Heading" comments are the categories shown by the keybind-cheatsheet
-- plugin; each bind's `description` is the label next to it.

---@module 'hl'

local v       = require("variables")
local mainMod = v.mainMod
local ipc     = v.ipc

-- 1. Applications
hl.bind(mainMod .. " + Return",         hl.dsp.exec_cmd("kitty"),                      { description = "Terminal (kitty)" })
hl.bind(mainMod .. " + SHIFT + RETURN", hl.dsp.exec_cmd("[float; size 1200 675] kitty"), { description = "Floating terminal" })
hl.bind(mainMod .. " + E",              hl.dsp.exec_cmd("luciole"),                   { description = "File manager (Luciole)" })
hl.bind("XF86Calculator",               hl.dsp.exec_cmd("[float; size 400 800; pin] gnome-calculator"), { description = "Calculator" })

-- 2. Shell & Panels
hl.bind("SUPER_L",                          hl.dsp.exec_cmd(ipc .. " panel-toggle launcher"), { release = true, description = "Launcher (Super alone)" })
hl.bind(mainMod .. " + SPACE",              hl.dsp.exec_cmd(ipc .. " panel-toggle launcher"),                  { description = "Launcher" })
hl.bind(mainMod .. " + D",                  hl.dsp.exec_cmd(ipc .. " panel-toggle control-center"),            { description = "Control center" })
hl.bind(mainMod .. " + N",                  hl.dsp.exec_cmd(ipc .. " panel-toggle control-center notifications"), { description = "Notifications" })
hl.bind(mainMod .. " + I",                  hl.dsp.exec_cmd(ipc .. " settings-open"),                          { description = "Noctalia settings" })
hl.bind(mainMod .. " + V",                  hl.dsp.exec_cmd(ipc .. " panel-toggle clipboard"),                 { description = "Clipboard history" })
hl.bind(mainMod .. " + PERIOD",             hl.dsp.exec_cmd(ipc .. " panel-toggle launcher /emo"),             { description = "Emoji picker" })
hl.bind(mainMod .. " + ESCAPE",             hl.dsp.exec_cmd(ipc .. " panel-toggle session"),                   { description = "Session menu" })
hl.bind(mainMod .. " + L",                  hl.dsp.exec_cmd(ipc .. " panel-toggle session"),                   { description = "Session menu" })
hl.bind(mainMod .. " + SHIFT + ESCAPE",     hl.dsp.exec_cmd(ipc .. " panel-toggle avivbintangaringga/nextboot-selector:panel"), { description = "Next-boot selector" })
hl.bind(mainMod .. " + SHIFT + L",          hl.dsp.exec_cmd(ipc .. " panel-toggle avivbintangaringga/nextboot-selector:panel"), { description = "Next-boot selector" })
hl.bind(mainMod .. " + W",                  hl.dsp.exec_cmd(ipc .. " plugin gravityboots/gwallcards:service all toggle"),       { description = "Wallpaper picker (gwallcards)" })
hl.bind(mainMod .. " + SLASH",              hl.dsp.exec_cmd(ipc .. " panel-toggle kenn/keybind-cheatsheet:cheatsheet"),         { description = "Keybind cheatsheet" })
hl.bind("XF86Launch2",                      hl.dsp.exec_cmd(ipc .. " panel-toggle control-center system"),     { description = "System panel" })

-- 3. Window Switching & Overview
hl.bind("ALT + Tab",        hl.dsp.exec_cmd("snappy-switcher next --mod alt"), { description = "Snappy Switcher" })
hl.bind("SUPER + TAB",      function() hl.plugin.scrolloverview.overview("toggle all") end, { description = "Scrolling Window Overview" })
-- hl.bind("ALT + Tab",        hl.dsp.exec_cmd("noctalia msg window-switcher hold"), { description = "Noctalia Window Switcher" })  -- non-scrolling window management only
-- hl.bind("SUPER + TAB",      function() hl.plugin.hyprexpo.expo("toggle") end, { description = "hyprexpo Window Overview" })  -- non-scrolling window management only

-- 4. Screenshots
hl.bind("PRINT",                                hl.dsp.exec_cmd("hyprshot -m region"),                         { description = "Screenshot: region" })
hl.bind("SHIFT + PRINT",                        hl.dsp.exec_cmd("hyprshot -m region --raw | swappy -f -"),     { description = "Screenshot: region (edit)" })
hl.bind(mainMod .. " + PRINT",                  hl.dsp.exec_cmd("hyprshot -m output"),                         { description = "Screenshot: monitor" })
hl.bind(mainMod .. " + SHIFT + PRINT",          hl.dsp.exec_cmd("hyprshot -m output --raw | swappy -f -"),     { description = "Screenshot: monitor (edit)" })
hl.bind("CTRL + PRINT",                         hl.dsp.exec_cmd("hyprshot -m output -m active"),               { description = "Screenshot: active monitor" })
hl.bind("CTRL + SHIFT + PRINT",                 hl.dsp.exec_cmd("hyprshot -m output -m active --raw | swappy -f -"), { description = "Screenshot: active monitor (edit)" })
hl.bind("ALT + PRINT",                          hl.dsp.exec_cmd("hyprshot -m window"),                         { description = "Screenshot: window" })
hl.bind("ALT + SHIFT + PRINT",                  hl.dsp.exec_cmd("hyprshot -m window --raw | swappy -f -"),     { description = "Screenshot: window (edit)" })

-- 5. Utilities
-- local mm = v.home .. "/.local/bin/monitor-manager.sh"
-- hl.bind(mainMod .. " + ALT + P",         hl.dsp.exec_cmd(mm .. " rotate"),      { description = "Rotate focused monitor" })
-- hl.bind(mainMod .. " + CTRL + ALT + left",  hl.dsp.exec_cmd(mm .. " place left"),  { description = "External monitor: left of laptop" })
-- hl.bind(mainMod .. " + CTRL + ALT + right", hl.dsp.exec_cmd(mm .. " place right"), { description = "External monitor: right of laptop" })
-- hl.bind(mainMod .. " + CTRL + ALT + up",    hl.dsp.exec_cmd(mm .. " place up"),    { description = "External monitor: above laptop" })
-- hl.bind(mainMod .. " + CTRL + ALT + down",  hl.dsp.exec_cmd(mm .. " place down"),  { description = "External monitor: below laptop" })
-- hl.bind("SUPER + ALT + space",                  hl.dsp.exec_cmd("fcitx5-remote -t"))  -- keyboard language switch
hl.bind(mainMod .. " + SHIFT + G",              hl.dsp.exec_cmd(v.home .. "/.local/bin/gamemode-toggle.sh"), { description = "Game mode toggle" }) -- gamemode toggle with script
hl.bind(mainMod .. " + SHIFT + R",              hl.dsp.exec_cmd(ipc .. " plugin noctalia/screen_recorder:service all start portal"), { description = "Screen recorder" })
hl.bind(mainMod .. " + XF86Launch2",            hl.dsp.exec_cmd(v.home .. "/.local/bin/rice_flex.sh"),         { description = "Rice flex" })
hl.bind(mainMod .. " + SHIFT + XF86Launch2",    hl.dsp.exec_cmd(v.home .. "/.local/bin/rice_flex_2.sh"),       { description = "Rice flex 2" })
hl.bind("CTRL + ALT + DELETE",                  hl.dsp.exec_cmd(ipc .. " wallpaper-set " .. v.home .. "/Pictures/Wallpapers/cooked.png && notify-send -u critical \"FAHHHHH\""), { description = "Cooked wallpaper" })

-- 6. Media & Hardware Keys
hl.bind("XF86MonBrightnessUp",      hl.dsp.exec_cmd(ipc .. " brightness-up"),   { repeating = true, locked = true, description = "Brightness up" })
hl.bind("XF86MonBrightnessDown",    hl.dsp.exec_cmd(ipc .. " brightness-down"), { repeating = true, locked = true, description = "Brightness down" })
hl.bind("XF86AudioRaiseVolume",     hl.dsp.exec_cmd(ipc .. " volume-up 5"),     { repeating = true, locked = true, description = "Volume up" })
hl.bind("XF86AudioLowerVolume",     hl.dsp.exec_cmd(ipc .. " volume-down 5"),   { repeating = true, locked = true, description = "Volume down" })
hl.bind(mainMod .. " + mouse_up",   hl.dsp.exec_cmd(ipc .. " volume-up 1"),     { locked = true, description = "Volume up (fine)" })
hl.bind(mainMod .. " + mouse_down", hl.dsp.exec_cmd(ipc .. " volume-down 1"),   { locked = true, description = "Volume down (fine)" })
hl.bind("XF86AudioMute",            hl.dsp.exec_cmd(ipc .. " volume-mute"),     { locked = true, description = "Mute" })
hl.bind("XF86AudioPlay",            hl.dsp.exec_cmd(ipc .. " media toggle"),    { locked = true, description = "Play / pause" })
hl.bind("XF86AudioPause",           hl.dsp.exec_cmd(ipc .. " media toggle"),    { locked = true, description = "Play / pause" })
hl.bind("XF86AudioNext",            hl.dsp.exec_cmd(ipc .. " media next"),      { locked = true, description = "Next track" })
hl.bind("XF86AudioPrev",            hl.dsp.exec_cmd(ipc .. " media previous"),  { locked = true, description = "Previous track" })
hl.bind(mainMod .. " + M",          hl.dsp.exec_cmd(ipc .. " mic-mute"),        { locked = true, description = "Mute microphone" })
hl.bind("ALT + M",                  hl.dsp.exec_cmd("echo \"run-shortcut toggleMute\" | socat - UNIX-CONNECT:/run/user/1000/vesktop.sock"), { locked = true, description = "Mute on Vesktop" })
hl.bind("ALT + D",                  hl.dsp.exec_cmd("echo \"run-shortcut toggleDeafen\" | socat - UNIX-CONNECT:/run/user/1000/vesktop.sock"), { locked = true, description = "Deafen on Vesktop" })

-- 7. Window & Layout Management
hl.bind(mainMod .. " + Q",              hl.dsp.window.close(),      { description = "Close window" })
hl.bind(mainMod .. " + SHIFT + space",  hl.dsp.window.float(),      { description = "Toggle floating" })
hl.bind(mainMod .. " + F",              hl.dsp.window.fullscreen(), { description = "Fullscreen" })
hl.bind(mainMod .. " + SHIFT + D",      hl.dsp.exec_cmd(v.home .. "/.local/bin/layout-toggle.sh"), { description = "Toggle layout (dwindle / scrolling)" })

-- 8. Dwindle Layout
hl.bind(mainMod .. " + Left",           hl.dsp.focus({ direction = "left"  }), { description = "Focus left" })
hl.bind(mainMod .. " + Down",           hl.dsp.focus({ direction = "down"  }), { description = "Focus down" })
hl.bind(mainMod .. " + Up",             hl.dsp.focus({ direction = "up"    }), { description = "Focus up" })
hl.bind(mainMod .. " + Right",          hl.dsp.focus({ direction = "right" }), { description = "Focus right" })
hl.bind(mainMod .. " + SHIFT + Left",   hl.dsp.window.move({ direction = "left"  }), { description = "Move window left" })
hl.bind(mainMod .. " + SHIFT + Down",   hl.dsp.window.move({ direction = "down"  }), { description = "Move window down" })
hl.bind(mainMod .. " + SHIFT + Up",     hl.dsp.window.move({ direction = "up"    }), { description = "Move window up" })
hl.bind(mainMod .. " + SHIFT + Right",  hl.dsp.window.move({ direction = "right" }), { description = "Move window right" })
hl.bind(mainMod .. " + CTRL + Left",    hl.dsp.window.resize({ x = -20, y =   0, relative = true }), { repeating = true, description = "Resize left" })
hl.bind(mainMod .. " + CTRL + Right",   hl.dsp.window.resize({ x =  20, y =   0, relative = true }), { repeating = true, description = "Resize right" })
hl.bind(mainMod .. " + CTRL + Up",      hl.dsp.window.resize({ x =   0, y = -20, relative = true }), { repeating = true, description = "Resize up" })
hl.bind(mainMod .. " + CTRL + Down",    hl.dsp.window.resize({ x =   0, y =  20, relative = true }), { repeating = true, description = "Resize down" })

-- 9. Scrolling Layout
hl.bind(mainMod .. " + BracketLeft",            hl.dsp.layout("move -col"),             { description = "Scroll to previous column" })
hl.bind(mainMod .. " + BracketRight",           hl.dsp.layout("move +col"),             { description = "Scroll to next column" })
hl.bind(mainMod .. " + SHIFT + BracketLeft",    hl.dsp.layout("swapcol l"),             { description = "Swap column left" })
hl.bind(mainMod .. " + SHIFT + BracketRight",   hl.dsp.layout("swapcol r"),             { description = "Swap column right" })
hl.bind(mainMod .. " + CTRL + BracketLeft",     hl.dsp.layout("colresize -conf"),       { description = "Shrink column" })
hl.bind(mainMod .. " + CTRL + BracketRight",    hl.dsp.layout("colresize +conf"),       { description = "Grow column" })
hl.bind(mainMod .. " + SHIFT + F",              hl.dsp.layout("fit expand"),            { description = "Fit expand" })
hl.bind(mainMod .. " + Minus",                  hl.dsp.layout("consume_or_expel prev"), { description = "Consume / expel to previous column" })
hl.bind(mainMod .. " + Equal",                  hl.dsp.layout("consume_or_expel next"), { description = "Consume / expel to next column" })

-- 10. Workspaces
-- Switch workspaces: mainMod + [0-9]
for i = 1, 9 do
    hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }), { description = "Go to workspace " .. i })
end
hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }), { description = "Go to workspace 10" })

-- Move active window to workspace: mainMod + SHIFT + [0-9]
for i = 1, 9 do
    hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }), { description = "Move window to workspace " .. i })
end
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }), { description = "Move window to workspace 10" })

-- Special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"),           { description = "Toggle scratchpad" })
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }), { description = "Send window to scratchpad" })

-- 11. Mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true, description = "Move window (drag)" })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Resize window (drag)" })
