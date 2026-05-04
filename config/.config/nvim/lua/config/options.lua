-- 24-bit color (required by nvim-colorizer and our matugen guifg/guibg highlights)
vim.opt.termguicolors = true

-- Treesitter-driven folding (works through Svelte's HTML/JS/CSS injections).
-- foldlevel=99 keeps everything open by default; use zc/zM to fold on demand.
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 99
vim.opt.foldenable = true

-- LSP Server to use for TypeScript.
---@type "vtsls" | "tsgo"
--vim.g.lazyvim_ts_lsp = "vtsls" -- currently the default

-- To use the newer, much faster `tsgo` LSP server, either:
-- * enable the `tsgo` extra, or
-- * set `vim.g.lazyvim_ts_lsp = "tsgo"` in your `options.lua`
vim.g.lazyvim_ts_lsp = "tsgo"
