local gh = require('core.util').gh

return {
  plugins = {
    { src = gh 'folke/which-key.nvim' },
    { src = gh 'nvim-lualine/lualine.nvim' },
  },
  setup = function()
    require('which-key').setup {
      delay = 0,
      icons = {
        mappings = vim.g.have_nerd_font,
        keys = vim.g.have_nerd_font and {} or {
          Up = '<Up> ',
          Down = '<Down> ',
          Left = '<Left> ',
          Right = '<Right> ',
          C = '<C-...> ',
          M = '<M-...> ',
          D = '<D-...> ',
          S = '<S-...> ',
          CR = '<CR> ',
          Esc = '<Esc> ',
          ScrollWheelDown = '<ScrollWheelDown> ',
          ScrollWheelUp = '<ScrollWheelUp> ',
          NL = '<NL> ',
          BS = '<BS> ',
          Space = '<Space> ',
          Tab = '<Tab> ',
          F1 = '<F1>',
          F2 = '<F2>',
          F3 = '<F3>',
          F4 = '<F4>',
          F5 = '<F5>',
          F6 = '<F6>',
          F7 = '<F7>',
          F8 = '<F8>',
          F9 = '<F9>',
          F10 = '<F10>',
          F11 = '<F11>',
          F12 = '<F12>',
        },
      },
      spec = {
        { '<leader>a', group = '[A]I / Claude' },
        { '<leader>c', group = '[C]ode', mode = { 'n', 'x' } },
        { '<leader>d', group = '[D]ocument' },
        { '<leader>r', group = '[R]ename' },
        { '<leader>s', group = '[S]earch' },
        { '<leader>w', group = '[W]orkspace' },
        { '<leader>t', group = '[T]oggle' },
        { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } },
        { '<leader>e', group = '[E]val / REPL' },
        { '<leader>x', group = 'E[x]ecute / Dispatch' },
      },
    }

    local lualine_auto = require 'lualine.themes.auto'
    local colors = {
      rosewater = '#f5e0dc',
      flamingo = '#f2cdcd',
      pink = '#f5c2e7',
      mauve = '#cba6f7',
      red = '#f38ba8',
      maroon = '#eba0ac',
      peach = '#fab387',
      yellow = '#f9e2af',
      green = '#a6e3a1',
      teal = '#94e2d5',
      sky = '#89dceb',
      sapphire = '#74c7ec',
      blue = '#89b4fa',
      lavender = '#b4befe',
      text = '#cdd6f4',
      subtext1 = '#bac2de',
      subtext0 = '#a6adc8',
      overlay2 = '#9399b2',
      overlay1 = '#7f849c',
      overlay0 = '#6c7086',
      surface2 = '#585b70',
      surface1 = '#45475a',
      surface0 = '#313244',
      base = '#1e1e2e',
      mantle = '#181825',
      crust = '#11111b',
    }
    if vim.g.colors_name == 'solarized' then
      local solarized = require('solarized.palette').solarized
      colors = {
        red = solarized.red,
        yellow = solarized.yellow,
        green = solarized.green,
        teal = solarized.cyan,
        blue = solarized.blue,
        surface0 = solarized.base01,
      }
    end

    local function separator()
      return {
        function()
          return '|'
        end,
        color = { fg = colors.surface0, bg = 'NONE', gui = 'bold' },
        padding = { left = 1, right = 1 },
      }
    end

    local function custom_branch()
      local branch = vim.b.gitsigns_head
      if branch == nil or branch == '' then
        return ''
      end
      return ' ' .. branch
    end

    local modes = { 'normal', 'insert', 'visual', 'replace', 'command', 'inactive', 'terminal' }
    for _, mode in ipairs(modes) do
      if lualine_auto[mode] and lualine_auto[mode].c then
        lualine_auto[mode].c.bg = 'NONE'
      end
    end

    require('lualine').setup {
      options = {
        theme = lualine_auto,
        component_separators = '',
        section_separators = '',
        globalstatus = true,
        disabled_filetypes = { statusline = {}, winbar = {} },
      },
      sections = {
        lualine_a = {
          {
            'mode',
            fmt = function(str)
              return str:sub(1, 1)
            end,
            color = function()
              local mode = vim.fn.mode()
              if mode == '\22' then
                return { fg = 'none', bg = colors.red, gui = 'bold' }
              elseif mode == 'V' then
                return { fg = colors.red, bg = 'none', gui = 'underline,bold' }
              else
                return { fg = colors.red, bg = 'none', gui = 'bold' }
              end
            end,
            padding = { left = 0, right = 0 },
          },
        },
        lualine_b = {
          separator(),
          {
            custom_branch,
            color = { fg = colors.green, bg = 'none', gui = 'bold' },
            padding = { left = 0, right = 0 },
          },
          {
            'diff',
            colored = true,
            diff_color = {
              added = { fg = colors.teal, bg = 'none', gui = 'bold' },
              modified = { fg = colors.yellow, bg = 'none', gui = 'bold' },
              removed = { fg = colors.red, bg = 'none', gui = 'bold' },
            },
            symbols = { added = '+', modified = '~', removed = '-' },
            source = nil,
            padding = { left = 1, right = 0 },
          },
        },
        lualine_c = {
          separator(),
          {
            'filetype',
            icon_only = true,
            colored = false,
            color = { fg = colors.blue, bg = 'none', gui = 'bold' },
            padding = { left = 0, right = 1 },
          },
          {
            'filename',
            file_status = true,
            path = 0,
            shorting_target = 20,
            symbols = {
              modified = '[+]',
              readonly = '[-]',
              unnamed = '[?]',
              newfile = '[!]',
            },
            color = { fg = colors.blue, bg = 'none', gui = 'bold' },
            padding = { left = 0, right = 0 },
          },
          separator(),
          {
            function()
              local bufnr_list = vim.fn.getbufinfo { buflisted = 1 }
              local total = #bufnr_list
              local current_bufnr = vim.api.nvim_get_current_buf()
              local current_index = 0
              for i, buf in ipairs(bufnr_list) do
                if buf.bufnr == current_bufnr then
                  current_index = i
                  break
                end
              end
              return string.format(' %d/%d', current_index, total)
            end,
            color = { fg = colors.yellow, bg = 'none', gui = 'bold' },
            padding = { left = 0, right = 0 },
          },
        },
        lualine_x = {
          {
            'fileformat',
            color = { fg = colors.yellow, bg = 'none', gui = 'bold' },
            symbols = { unix = '', dos = '', mac = '' },
            padding = { left = 0, right = 0 },
          },
          {
            'encoding',
            color = { fg = colors.yellow, bg = 'none', gui = 'bold' },
            padding = { left = 1, right = 0 },
          },
          separator(),
          {
            function()
              local size = vim.fn.getfsize(vim.api.nvim_buf_get_name(0))
              if size < 0 then
                return '-'
              elseif size < 1024 then
                return size .. 'B'
              elseif size < 1024 * 1024 then
                return string.format('%.1fK', size / 1024)
              elseif size < 1024 * 1024 * 1024 then
                return string.format('%.1fM', size / (1024 * 1024))
              else
                return string.format('%.1fG', size / (1024 * 1024 * 1024))
              end
            end,
            color = { fg = colors.blue, bg = 'none', gui = 'bold' },
            padding = { left = 0, right = 0 },
          },
        },
        lualine_y = {
          separator(),
          {
            'diagnostics',
            sources = { 'nvim_diagnostic' },
            sections = { 'error', 'warn', 'info', 'hint' },
            diagnostics_color = {
              error = function()
                local count = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.ERROR })
                return { fg = (count == 0) and colors.green or colors.red, bg = 'none', gui = 'bold' }
              end,
              warn = function()
                local count = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.WARN })
                return { fg = (count == 0) and colors.green or colors.yellow, bg = 'none', gui = 'bold' }
              end,
              info = function()
                local count = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.INFO })
                return { fg = (count == 0) and colors.green or colors.blue, bg = 'none', gui = 'bold' }
              end,
              hint = function()
                local count = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity.HINT })
                return { fg = (count == 0) and colors.green or colors.teal, bg = 'none', gui = 'bold' }
              end,
            },
            symbols = {
              error = '󰅚 ',
              warn = '󰀪 ',
              info = '󰋽 ',
              hint = '󰌶 ',
            },
            colored = true,
            update_in_insert = false,
            always_visible = true,
            padding = { left = 0, right = 0 },
          },
        },
        lualine_z = {
          separator(),
          {
            'progress',
            color = { fg = colors.red, bg = 'none', gui = 'bold' },
            padding = { left = 0, right = 0 },
          },
          {
            'location',
            color = { fg = colors.red, bg = 'none', gui = 'bold' },
            padding = { left = 1, right = 0 },
          },
        },
      },
    }
  end,
}

-- vim: ts=2 sts=2 sw=2 et
