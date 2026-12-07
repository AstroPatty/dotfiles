function SetColor(color)
  color = color or 'tokyonight-night'
  vim.cmd.colorscheme(color)
end

SetColor()
vim.cmd.hi 'Comment gui=none'
vim.api.nvim_set_hl(0, '@string.documentation', {
  fg = '#e0af68',
})
-- ty's semantic string tokens override tree-sitter's docstring capture
vim.api.nvim_set_hl(0, '@lsp.type.string.python', {})
-- rust-analyzer tags anything it can't resolve (macro output, cfg'd code, etc.)
-- as an unresolvedReference semantic token; tokyonight draws that as a red
-- undercurl, but the matching diagnostics are experimental/off, so there's no message.
vim.api.nvim_set_hl(0, '@lsp.type.unresolvedReference', {})
