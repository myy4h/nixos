local mainMod = "SUPER"

local term = "kitty"
local browser = "helium"
--local browser = "helium"
local fileEx = "luciole"

--mimic minimized
hl.bind(mainMod .. " + X", function()
    if hl.get_workspace("special:minimized") then
        hl.dispatch(hl.dsp.window.move({ workspace = hl.get_active_workspace(), window = "tag:minimized" }))
        hl.dispatch(hl.dsp.window.clear_tags({ window = "tag:minimized" }))
    else
        hl.dispatch(hl.dsp.window.tag({ tag = "minimized", window = hl.get_active_window() }))
        hl.dispatch(hl.dsp.window.move({ workspace = "special:minimized", follow = false }))
    end
end)

hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(term))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("kitty -e btop"))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd("QTWEBENGINE_FORCE_USE_GBM=0 qutebrowser"))
hl.bind("SUPER + SPACE", hl.dsp.exec_cmd("rofi -show combi -modes combi -combi-modes \"window,drun\""))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileEx))
hl.bind(mainMod .. "+ SHIFT + E", hl.dsp.exec_cmd(term .. " -e yazi"))

hl.bind(mainMod .. " + SHIFT + O", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + O", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))


local closeWindowBind = hl.bind(mainMod .. " + Q", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind(mainMod .. " + M",
    hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))

hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle only

hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("hyprshot -m region --clipboard-only"))
hl.bind("PRINT", hl.dsp.exec_cmd("hyprshot -m active --mode output"))

hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(
    'hyprshot -m region --raw | satty --filename - --early-exit --copy-command wl-copy --output-filename "$HOME/Images/Screenshots/satty-$(date +%Y%m%d-%H%M%S).png"'
))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })


local resize = hl.dsp.window.resize
local step = 20
hl.bind(mainMod .. " + mouse:273", resize(), { mouse = true })
hl.bind(mainMod .. " + SHIFT + left", resize({ x = -step, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + right", resize({ x = step, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + up", resize({ x = 0, y = -step, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + down", resize({ x = 0, y = step, relative = true }), { repeating = true })


-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))


local wsKeys = {
    [1] = "ampersand",
    [2] = "eacute",
    [3] = "quotedbl",
    [4] = "apostrophe",
    [5] = "parenleft",
    [6] = "minus",
    [7] = "egrave",
    [8] = "underscore",
    [9] = "ccedilla",
    [10] = "agrave",
}

for i = 1, 10 do
    local key = wsKeys[i]
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + G", hl.dsp.focus({ workspace = "name:game" }))
hl.bind(mainMod .. " + SHIFT + G", hl.dsp.window.move({ workspace = "name:game" }))

hl.bind(mainMod .. " + D", hl.dsp.focus({ workspace = "name:dev" }))
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.window.move({ workspace = "name:dev" }))
