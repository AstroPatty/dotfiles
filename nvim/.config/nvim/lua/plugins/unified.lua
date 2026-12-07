require('unified').setup {
  signs = {
    add = '│',
    delete = '│',
    change = '│',
  },
  highlights = {
    add = 'DiffAdd',
    delete = 'DiffDelete',
    change = 'DiffChange',
  },
  line_symbols = {
    add = '+',
    delete = '-',
    change = '~',
  },
  auto_refresh = true, -- Whether to automatically refresh diff when buffer changes
  -- When true, showing a diff moves the cursor to the first changed hunk -- both
  -- when opening a file from the tree and when :Unified runs on the current
  -- buffer. Set false to leave the cursor where it is.
  jump_to_first_hunk = true,
  -- When true, :Unified opens its diff view (the content window and the file
  -- tree) in a new tab, leaving your current window layout untouched. `:Unified
  -- -t` forces this for a single invocation regardless of this setting.
  tab = false,
  file_tree = {
    enabled = true, -- When false, :Unified does not open the tree; the diff is shown for the current buffer.
    width = 30, -- Width of the tree window (columns, or a 0-1 fraction of the editor width)
    filename_first = true, -- Show filename before directory path (Snacks backend only)
    -- When true, :Unified moves the cursor into the tree on open.
    -- When false, focus stays in your buffer. Either way the current buffer's diff is shown.
    focus = false,
  },
}
