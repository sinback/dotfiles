-- 24-bit color (required by nvim-colorizer and our matugen guifg/guibg highlights)
vim.opt.termguicolors = true

-- LSP Server to use for TypeScript.
---@type "vtsls" | "tsgo"
--vim.g.lazyvim_ts_lsp = "vtsls" -- currently the default

-- To use the newer, much faster `tsgo` LSP server, either:
-- * enable the `tsgo` extra, or
-- * set `vim.g.lazyvim_ts_lsp = "tsgo"` in your `options.lua`
vim.g.lazyvim_ts_lsp = "tsgo"
