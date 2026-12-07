require('mini.ai').setup { n_lines = 500 }
require('mini.surround').setup()

local statusline = require 'mini.statusline'
statusline.setup { use_icons = vim.g.have_nerd_font }

---@diagnostic disable-next-line: duplicate-set-field
statusline.section_location = function()
  return '%2l:%-2v'
end

local pick = require 'mini.pick'
local extra = require 'mini.extra'
pick.setup()
extra.setup()

local pick_builtin = pick.builtin
local extra_pickers = extra.pickers

local map = function(keys, func, desc)
  vim.keymap.set('n', keys, func, { desc = desc })
end

map('<leader>sh', pick_builtin.help, '[S]earch [H]elp')
map('<leader>sk', extra_pickers.keymaps, '[S]earch [K]eymaps')
map('<leader>sf', pick_builtin.files, '[S]earch [F]iles')
map('<leader>ss', function()
  local names = vim.tbl_keys(pick.registry)
  table.sort(names)
  local chosen = pick.start {
    source = {
      items = names,
      name = 'Pickers',
      choose = function() end,
    },
  }
  if chosen then
    pick.registry[chosen]()
  end
end, '[S]earch [S]elect picker')
map('<leader>sw', function()
  pick_builtin.grep { pattern = vim.fn.expand '<cword>' }
end, '[S]earch current [W]ord')
map('<leader>sg', pick_builtin.grep_live, '[S]earch by [G]rep')
map('<leader>sd', extra_pickers.diagnostic, '[S]earch [D]iagnostics')
map('<leader>sr', pick_builtin.resume, '[S]earch [R]esume')
map('<leader>s.', extra_pickers.oldfiles, '[S]earch Recent Files ("." for repeat)')
map('<leader>sb', pick_builtin.buffers, '[S]earch [B]uffers')
map('<leader>st', function()
  extra_pickers.buf_lines { scope = 'current' }
end, '[/] Fuzzily search in current buffer')
map('<leader>s/', function()
  extra_pickers.buf_lines { scope = 'all' }
end, '[S]earch [/] open buffers')
map('<leader>sn', function()
  pick_builtin.files(nil, { source = { cwd = vim.fn.stdpath 'config' } })
end, '[S]earch [N]eovim files')
