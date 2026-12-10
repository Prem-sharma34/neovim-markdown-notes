return {
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = {
      options = {
        theme = "auto",
        icons_enabled = false,
        component_separators = "|",
        section_separators = "",
        globalstatus = true,
      },
      sections = {
        lualine_b = { { "branch", icon = "" }, "diff", "diagnostics" },
      },
    },
  },

  {
    "lukas-reineke/indent-blankline.nvim",
    event = { "BufReadPost", "BufNewFile" },
    main = "ibl",
    opts = {
      indent = { char = "│" },
      scope = { enabled = false },
    },
  },

  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "classic",
    },
    config = function(_, opts)
      require("which-key").setup(opts)
      require("which-key").add({
        { "<leader>b", group = "buffer" },
        { "<leader>c", group = "code" },
        { "<leader>f", group = "find" },
        { "<leader>h", group = "git hunk" },
        { "<leader>m", group = "markdown" },
        { "<leader>n", group = "notes" },
        { "<leader>r", group = "rename" },
        { "<leader>s", group = "split" },
        { "<leader>u", group = "ui" },
      })
    end,
  },
}
