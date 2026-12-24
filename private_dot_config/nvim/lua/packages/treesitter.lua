local gh = require('core.util').gh

return {
  plugins = {
    { src = gh 'nvim-treesitter/nvim-treesitter', version = 'main' },
  },
  setup = function()
    -- tree-sitter build looks for MSVC on Windows unless told otherwise
    if vim.fn.has 'win32' == 1 and not vim.env.CC then
      vim.env.CC = 'gcc'
    end

    require('nvim-treesitter').setup {}

    require('nvim-treesitter').install {
      'bash',
      'c',
      'clojure',
      'diff',
      'html',
      'lua',
      'luadoc',
      'markdown',
      'markdown_inline',
      'python',
      'query',
      'vim',
      'vimdoc',
      'yaml',
    }

    vim.api.nvim_create_autocmd('FileType', {
      callback = function(args)
        pcall(vim.treesitter.start, args.buf)
      end,
    })
  end,
}

-- vim: ts=2 sts=2 sw=2 et
