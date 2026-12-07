-- BQN language support (LSP is configured in plugins/lspconfig.lua)

-- Tree-sitter parser (not in nvim-treesitter's list); install with :TSInstall bqn
vim.api.nvim_create_autocmd('User', {
  pattern = 'TSUpdate',
  callback = function()
    require('nvim-treesitter.parsers').bqn = {
      install_info = {
        url = 'https://github.com/shnarazk/tree-sitter-bqn',
        revision = 'b4c339b771b1ecd3b6006cc99242f2e270b14abb',
        queries = 'queries',
      },
    }
  end,
})

-- First-party vim plugin from the BQN repo: glyph keymap (\ prefix), F1 glyph help, ftplugin settings
local bqn_vim = vim.fn.stdpath 'data' .. '/site/pack/core/opt/BQN/editors/vim'
if vim.uv.fs_stat(bqn_vim) then
  vim.opt.runtimepath:append(bqn_vim)
end

-- The plugin's keymap uses two-key lmaps (\r → ↑), which are cancelled by a short 'timeoutlen'.
-- Replace them in insert mode with a prefix mapping that waits for the next key indefinitely.
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'bqn',
  group = vim.api.nvim_create_augroup('bqn-glyphs', { clear = true }),
  callback = function(ev)
    local prefix = vim.g.bqn_prefix_key or '\\'
    local glyphs = {}
    for _, m in ipairs(vim.api.nvim_buf_get_keymap(ev.buf, 'l')) do
      local key = vim.fn.keytrans(vim.keycode(m.lhs)):sub(#vim.fn.keytrans(prefix) + 1)
      glyphs[key] = m.rhs
    end
    if vim.tbl_isempty(glyphs) then
      return
    end
    vim.bo[ev.buf].iminsert = 0 -- disable the lmaps in insert mode; :lmap/cmdline mappings stay
    vim.keymap.set('i', prefix, function()
      local ok, c = pcall(vim.fn.getcharstr)
      if not ok or c == '\27' then -- <Esc> cancels
        return ''
      end
      return glyphs[vim.fn.keytrans(c)] or (prefix .. c)
    end, { buffer = ev.buf, expr = true, replace_keycodes = false, desc = 'BQN glyph prefix' })
  end,
})
