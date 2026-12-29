return {
    "neovim/nvim-lspconfig",
    vim.lsp.config('nib', {
        cmd = { 'nib', 'lsp' },
        filetypes = { 'nix' },
        formatting = { command = { 'nixfmt' } },
        root_markers = { '.nib.toml', '.nib', 'flake.nix', '.git' },
        -- Optional, see the editor settings in configuration.md.
        settings = {
            nib = {
                configuration = { lint = { ignore = { 'unused-with' } } },
            },
        },
    }),
    {
        vim.lsp.enable({
            "lua_ls",
            "nixd",
            "ts_ls",
            "html",
            "tailwindcss",
            "rust_analyzer",
            "svelte",
            "clangd",
            "jdtls",
            "emmet_language_server",
            "qmlls",
            "gopls",
            "postgres_lsp",
            "nib"
        }),
    }
}
