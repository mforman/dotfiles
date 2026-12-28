local gh = require('core.util').gh

-- Matches the Solarized scheme Windows Terminal uses for PowerShell 7; WSL counts as Linux.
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

-- Written by ~/.local/bin/theme
local state = vim.fs.dirname(vim.fn.stdpath 'state') .. '/theme'
local current

local function sync()
  local ok, lines = pcall(vim.fn.readfile, state .. '/nvim')
  local theme = ok and lines[1] or 'catppuccin-mocha dark'
  if theme == current then
    return
  end
  current = theme
  local scheme, background = unpack(vim.split(theme, ' '))
  -- Otherwise setting 'background' reloads the old colorscheme first
  vim.g.colors_name = nil
  vim.o.background = background
  vim.cmd.colorscheme(scheme)
end

return {
  priority = 100,
  plugins = {
    { src = gh 'catppuccin/nvim' },
    { src = gh 'rose-pine/neovim', name = 'rose-pine' },
    { src = gh 'ellisonleao/gruvbox.nvim' },
    { src = gh 'folke/tokyonight.nvim' },
    { src = gh 'rebelot/kanagawa.nvim' },
    { src = gh 'gbprod/nord.nvim' },
  },
  setup = function()
    require('catppuccin').setup { transparent_background = true, term_colors = true }
    require('rose-pine').setup { styles = { transparency = true } }
    require('gruvbox').setup { transparent_mode = true }
    require('tokyonight').setup { transparent = true }
    require('kanagawa').setup { transparent = true }
    require('nord').setup { transparent = true }
    sync()

    vim.fn.mkdir(state, 'p')
    vim.uv.new_fs_event():start(state, {}, vim.schedule_wrap(sync))
  end,
}

-- vim: ts=2 sts=2 sw=2 et
