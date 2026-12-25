local gh = require('core.util').gh

-- Matches the Solarized scheme Windows Terminal uses for Windows shells; WSL counts as Linux.
if vim.fn.has 'win32' == 1 then
  return {
    priority = 100,
    plugins = {
      { src = gh 'maxmx03/solarized.nvim' },
    },
    setup = function()
      vim.cmd.colorscheme 'solarized'
    end,
  }
end

return {
  priority = 100,
  plugins = {
    { src = gh 'catppuccin/nvim' },
  },
  setup = function()
    require('catppuccin').setup {
      transparent_background = true,
    }
    vim.cmd.colorscheme 'catppuccin-mocha'
  end,
}

-- vim: ts=2 sts=2 sw=2 et
