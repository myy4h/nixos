local monitors = require("var.monitors")
local main = monitors.main.output

for i = 1, 10 do
    hl.workspace_rule({ workspace = tostring(i), monitor = main, default = i == 1, persistent = i == 1 })
end

hl.workspace_rule({ workspace = "name:game", monitor = main, default = false, persistent = false })
hl.workspace_rule({
    workspace = "name:dev",
    monitor = main,
    default = false,
    persistent = false,
    layout = "scrolling",
    gaps_in = 4,
    gaps_out = 4,
    layout_opts = {
        direction = "right"
    }
})
