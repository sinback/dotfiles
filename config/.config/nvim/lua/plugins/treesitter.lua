-- nvim-treesitter `main` branch: parser/query installer only (master is frozen).
-- Highlighting, folds, and indent are wired to Neovim's builtin treesitter APIs.
local langs = { 'svelte', 'typescript', 'javascript', 'css', 'html', 'python', 'lua' }

return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      require('nvim-treesitter').install(langs)

      vim.api.nvim_create_autocmd('FileType', {
        pattern = langs,
        callback = function()
          -- no parser yet (first run, install still in flight) -> stay on regex highlighting
          if not pcall(vim.treesitter.start) then return end
          vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })
    end,
  }
}
