---@type LazySpec
return {
  -- render-markdown: nvim-legacy's setting
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      anti_conceal = { enabled = false },
    },
  },

  -- blink.cmp: like nvim-legacy's nvim-cmp, select nothing until <C-n>/<C-p>,
  -- insert the selection as you move, and let <CR> fall through when nothing is selected
  {
    "saghen/blink.cmp",
    opts = {
      completion = {
        list = { selection = { preselect = false, auto_insert = true } },
      },
    },
  },

  -- LuaSnip: restore jump keymaps (friendly-snippets loaded by extra)
  {
    "L3MON4D3/LuaSnip",
    keys = {
      {
        "<c-j>",
        function()
          require("luasnip").jump(1)
        end,
        mode = { "i", "s" },
        desc = "Next Snippet",
      },
      {
        "<c-k>",
        function()
          require("luasnip").jump(-1)
        end,
        mode = { "i", "s" },
        desc = "Prev Snippet",
      },
    },
  },

  -- nvim-lint: no active linters (eslint handled by lang.typescript extra)
  {
    "mfussenegger/nvim-lint",
    opts = { linters_by_ft = {} },
  },
}
