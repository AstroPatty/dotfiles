--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`
require 'opts'
-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.highlight.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

require 'pack_init'
require 'keys'
vim.keymap.set('n', '<C-d>', function()
  vim.cmd 'normal! \x04' -- \x04 is the literal hex code for Ctrl-D
end, { noremap = true, silent = true })

-- Clears any input count and scrolls exactly half a screen up
vim.keymap.set('n', '<C-u>', function()
  vim.cmd 'normal! \x15' -- \x15 is the literal hex code for Ctrl-U
end, { noremap = true, silent = true })

vim.api.nvim_create_autocmd('FileType', {
  pattern = '*',
  callback = function()
    if vim.treesitter.language.get_lang(vim.bo.filetype) then
      pcall(vim.treesitter.start)
    end
  end,
})
