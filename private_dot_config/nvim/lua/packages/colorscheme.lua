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
local light = { ['catppuccin-latte'] = true, ['rose-pine-dawn'] = true }
local current

local function sync()
  local ok, lines = pcall(vim.fn.readfile, state .. '/current')
  local name = ok and lines[1] or 'catppuccin-mocha'
  if name == current then
    return
  end
  current = name
  -- Otherwise setting 'background' reloads the old colorscheme first
  vim.g.colors_name = nil
  vim.o.background = light[name] and 'light' or 'dark'
  vim.cmd.colorscheme(name == 'rose-pine' and 'rose-pine-main' or name)
end

return {
  priority = 100,
  plugins = {
    { src = gh 'catppuccin/nvim' },
    { src = gh 'rose-pine/neovim', name = 'rose-pine' },
    { src = gh 'gbprod/nord.nvim' },
  },
  setup = function()
    require('catppuccin').setup { transparent_background = true }
    require('rose-pine').setup { styles = { transparency = true } }
    require('nord').setup { transparent = true }
    sync()

    vim.fn.mkdir(state, 'p')
    vim.uv.new_fs_event():start(state, {}, vim.schedule_wrap(sync))
  end,
}

-- vim: ts=2 sts=2 sw=2 et
