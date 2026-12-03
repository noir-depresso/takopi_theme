return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "takopi-noir",
    },
  },
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.options = opts.options or {}

      local transparent = {
        a = { fg = "#e8a1b2", bg = "NONE", gui = "bold" },
        b = { fg = "#e2d8d5", bg = "NONE" },
        c = { fg = "#a39a9d", bg = "NONE" },
      }

      opts.options.theme = {
        normal = vim.deepcopy(transparent),
        insert = vim.deepcopy(transparent),
        visual = vim.deepcopy(transparent),
        replace = vim.deepcopy(transparent),
        command = vim.deepcopy(transparent),
        inactive = vim.deepcopy(transparent),
      }
    end,
  },
}
