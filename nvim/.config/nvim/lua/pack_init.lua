-- Build hooks must be registered before vim.pack.add()
vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'nvim-treesitter' and (kind == 'install' or kind == 'update') then
      vim.cmd 'TSUpdate'
    end
  end,
})

vim.pack.add {
  -- UI / colorschemes
  'https://github.com/folke/tokyonight.nvim',
  -- Editor plugins
  'https://github.com/echasnovski/mini.nvim',
  -- Git
  'https://github.com/lewis6991/gitsigns.nvim',
  'https://github.com/axkirillov/unified.nvim',
  -- Treesitter
  'https://github.com/nvim-treesitter/nvim-treesitter',
  -- BQN (only editors/vim is used; see plugins/bqn.lua)
  { src = 'https://github.com/mlochbaum/BQN', name = 'BQN' },
  -- LSP
  'https://github.com/neovim/nvim-lspconfig',
  -- Formatting
  'https://github.com/stevearc/conform.nvim',
  -- Markdown
  'https://github.com/OXY2DEV/markview.nvim',
}

-- Run plugin configs after all plugins are loaded
require 'plugins.colors'
require 'plugins.gitsigns'
require 'plugins.mini'
require 'plugins.lspconfig'
require 'plugins.conform'
require 'plugins.bqn'
require 'plugins.unified'
require 'plugins.markview'
