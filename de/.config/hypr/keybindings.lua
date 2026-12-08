--[[ KEYBINDINGS ]]--
-- https://wiki.hypr.land/Configuring/Basics/Binds/

-- main modifier
local mainMod = "SUPER"

-- quick binds
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(Terminal))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd(FileManager))
hl.bind(mainMod .. " + W", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + E", hl.dsp.layout("togglesplit")) -- dwindle
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle"}))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("pkill waybar || waybar"))
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload"))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd(NetworkUI))
hl.bind(mainMod .. " + SHIFT + A", hl.dsp.exec_cmd(AudioUI))

-- groups
hl.bind(mainMod .. " + G", hl.dsp.group.toggle())
hl.bind(mainMod .. " + TAB", hl.dsp.group.next())
hl.bind(mainMod .. " + SHIFT + TAB", hl.dsp.group.prev())

-- focus urgent window, or the last focused one
hl.bind(mainMod .. " + U", hl.dsp.focus({ urgent_or_last = true }))

-- dmenu
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("pkill " .. Menu .. " || " .. Menu .. " -show drun -replace -i"))
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd("pkill " .. Menu .. " || " .. Menu .. " -show combi -modes combi -combi-modes \"filebrowser,recursivebrowser\" -replace -i -matching regex"))
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("pkill " .. Menu .. " || " .. Menu .. " -show combi -modes combi -combi-modes \"drun,run\" -replace -i"))

-- MOVEMENT
-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))
-- same with hjkl
hl.bind(mainMod .. " + h", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + j", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + k", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "right" }))

-- WINDOWS
-- Move windows around workspace with mainMod + SHIFT + arrow keys
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.move({ direction = "down" }))
-- same with hjkl
hl.bind(mainMod .. " + SHIFT + h", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + l", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + k", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + j", hl.dsp.window.move({ direction = "down" }))

-- WORKSPACES
-- Switch workspaces with mainMod + [0-9], move active window with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i, on_current_monitor = true }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i, follow = false}))
end

-- Jump back and forth between the last two workspaces (like vim's Ctrl-^)
hl.bind(mainMod .. " + O", hl.dsp.focus({ workspace = "previous" }))
hl.bind(mainMod .. " + I", hl.dsp.focus({ workspace = "previous" }))

-- Special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("★"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:★" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n255 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n255 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- SCREENSHOTS
-- screenshot of a region
hl.bind("XF86SelectiveScreenshot", hl.dsp.exec_cmd('grim -g "$(slurp -w1)" - | tee ~/Pictures/Screenshots/Screenshot-$(date +%F_%T).png | wl-copy'))
-- full screenshot, opened in satty
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd('grim - | satty -f - --copy-command wl-copy -o "~/Pictures/Screenshots/%Y%m%d_%H%M%S.png"'))
-- hl.bind("Print", hl.dsp.exec_cmd("grimblast copysave area"))

-- TOUCHPAD
hl.config({
    input = {
        touchpad = {
            natural_scroll        = true,
            disable_while_typing  = true,
            tap_to_click          = true,  -- tapping replaces pressing for most clicks
            tap_and_drag          = true,
            drag_lock             = true,
            clickfinger_behavior  = false, -- 1/2/3-finger physical click = left/right/middle, anywhere on the pad
            scroll_factor         = 1.0,   -- tune; lower = slower scrolling
        },
        accel_profile = "adaptive",        -- or "flat" for 1:1 feel
    },

    gestures = {
        workspace_swipe_cancel_ratio       = 0.15, -- default 0.5
        workspace_swipe_min_speed_to_force = 30,   -- default 30
        workspace_swipe_distance           = 400,  -- default 300
        workspace_swipe_forever            = true,
        workspace_swipe_create_new         = false,
    },
})

-- 3-finger horizontal swipe between workspaces
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace", scale = 0.8 })
