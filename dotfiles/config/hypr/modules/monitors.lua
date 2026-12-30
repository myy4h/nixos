local monitors = require("var.monitors")

hl.monitor({ output = monitors.main.output, mode = monitors.main.mode, position = "0x0", scale = auto, vrr = 2, bitdepth = 10 })

hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = auto,
    mirror = "eDP-1",
})
