require('config.options')
require('config.keybinds')
require('config.lazy')
require("oil").setup({
    float = {
        max_width = 0.7,
        max_height = 0.8,
    },
})
vim.opt.termguicolors = true

vim.opt.guicursor = "n-v-c:block-Cursor,i-ci-ve:ver25-Cursor,r-cr-o:hor20-Cursor"

vim.api.nvim_set_hl(0, "Cursor", { fg = "#f5f5dc", })
