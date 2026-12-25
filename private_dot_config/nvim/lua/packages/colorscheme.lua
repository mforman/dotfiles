local gh = require('core.util').gh

return {
  priority = 100,
  plugins = {
    { src = gh 'catppuccin/nvim' },
  },
  setup = function()
    -- Light on native Windows, like Windows Terminal's Windows shells; WSL counts as Linux.
    -- Opaque there, because Latte's dark text is unreadable if the terminal is dark.
    local windows = vim.fn.has 'win32' == 1
    require('catppuccin').setup {
      transparent_background = not windows,
    }
    vim.cmd.colorscheme(windows and 'catppuccin-latte' or 'catppuccin-mocha')
  end,
}

-- vim: ts=2 sts=2 sw=2 et
