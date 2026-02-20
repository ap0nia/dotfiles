return {
  "akinsho/bufferline.nvim",

  dependencies = {
    "nvim-tree/nvim-web-devicons"
  },

  after = {
    "catppuccin"
  },

  opts = function()
    return {
      options = {
        separator_style = "slant",
        mode = "tabs"
      },
      highlights = require("catppuccin.special.bufferline").get_theme()
    }
  end
}
