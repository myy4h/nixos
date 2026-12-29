return {
    "thesimonho/kanagawa-paper",
    branch = "neovim",
    lazy = false,
    priority = 1000,
    opts = {}, -- your configuration
    config = function(_, opts)
        require("kanagawa-paper").setup(opts)
        vim.cmd.colorscheme("kanagawa-paper-ink")
    end,
}
