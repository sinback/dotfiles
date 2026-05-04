return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'master',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      require('nvim-treesitter.configs').setup({
        ensure_installed = { 'svelte', 'typescript', 'javascript', 'css', 'html', 'python', 'lua' },
        highlight = { enable = true },
        indent = { enable = true },
      })
    end,
  }
}
