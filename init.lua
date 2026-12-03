require("config.lazy")

vim.opt.tabstop = 2      -- Visual width of a tab, tabs bec
vim.opt.softtabstop = 2  -- Number of spaces a tab counts for while editing
vim.opt.shiftwidth = 2   -- Size of an indent
vim.opt.expandtab = true -- Turn tabs into spaces
vim.opt.termguicolors = true -- For nvim-notify

-- line numbers
vim.opt.nu = true
vim.opt.relativenumber = true

-- Use nvim-notify for hardtime and i guess other stuff
-- could move this into plugin
vim.notify = require("notify")

-- Replace common whitespace chars with visible
vim.opt.list = true
vim.opt.listchars = {
  tab = '⇥ ',
  trail = '·',  -- Optional: shows trailing spaces
  extends = '»', -- Optional: character to show when lines extend off-screen
  precedes = '«', -- Optional: character to show when lines extend off-screen
}

vim.opt.colorcolumn = "81"

-- init treesitter for each file, is this actually needed?
vim.api.nvim_create_autocmd('FileType', {
  pattern = { '<filetype>' },
  callback = function() vim.treesitter.start() end,
})

vim.api.nvim_create_user_command('Format', function()
    vim.lsp.buf.format({ async = true })
end, {})

-- Neotree shortcut
vim.api.nvim_create_user_command('Nt', function()
  vim.cmd("Neotree")
end, { nargs = 0 })
