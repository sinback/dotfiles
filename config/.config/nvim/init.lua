require("config.options")
require("config.lazy")

vim.cmd.colorscheme("matugen")

-- matugen regenerates colors/matugen.vim and pokes running instances with
-- `pkill -SIGUSR1 nvim` (see matugen config.toml); re-source on that signal
vim.api.nvim_create_autocmd("Signal", {
  pattern = "SIGUSR1",
  callback = function()
    vim.cmd.colorscheme("matugen")
  end,
})

vim.opt.tabstop = 2      -- Number of spaces that a <Tab> in the file counts for
vim.opt.shiftwidth = 2   -- Number of spaces to use for each step of (auto)indent
vim.opt.expandtab = true -- Use spaces instead of tabs
vim.opt.softtabstop = 2  -- Number of spaces that a <Tab> counts for while performing editing operations
