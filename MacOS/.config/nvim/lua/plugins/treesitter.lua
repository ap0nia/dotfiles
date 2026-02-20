return {
  "nvim-treesitter/nvim-treesitter",

  lazy = false,

  build = ":TSUpdate",

  config = function()
    vim.api.nvim_create_autocmd('FileType', {
      -- Either automatically install treesitter language for current file type,
      -- or only enable treesitter highlighting if language for current file type is installed.
      -- https://github.com/nvim-treesitter/nvim-treesitter/issues/8221#issuecomment-3436432468
      callback = function(args)
        local treesitter = require('nvim-treesitter')

        local lang = vim.treesitter.language.get_lang(args.match)

        if vim.list_contains(treesitter.get_installed(), lang) then
          vim.treesitter.start(args.buf)
        end
      end,
    })
  end
}
