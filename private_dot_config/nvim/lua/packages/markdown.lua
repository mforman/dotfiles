local gh = require('core.util').gh

return {
  plugins = {
    { src = gh 'obsidian-nvim/obsidian.nvim' },
    { src = gh 'MeanderingProgrammer/render-markdown.nvim' },
  },
  setup = function()
    if vim.fn.isdirectory(vim.fn.expand '~/obsidian') == 1 then
      require('obsidian').setup {
        legacy_commands = false,
        ui = { enable = false },
        workspaces = vim
          .iter(vim.fs.dir(vim.fn.expand '~/obsidian'))
          :filter(function(name, type) return type == 'directory' and vim.uv.fs_stat(vim.fn.expand('~/obsidian/' .. name .. '/.obsidian')) end)
          :map(function(name) return { name = name, path = '~/obsidian/' .. name } end)
          :totable(),
        notes_subdir = 'Areas/Fleeting Notes',
        daily_notes = {
          folder = 'Journal/Weekly',
          date_format = '%Y/%Y-W%W',
          alias_format = '%Y/%Y-W%W',
          default_tags = { 'type/journal' },
          template = 'Resources/Templates/Weekly',
        },
      }
    end

    require('render-markdown').setup { latex = { enabled = false } }
  end,
}

-- vim: ts=2 sts=2 sw=2 et
