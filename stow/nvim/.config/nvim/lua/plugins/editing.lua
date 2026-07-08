return {
  -- Treesitter
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      ensure_installed = {
        "bash", "c", "diff", "html", "lua", "luadoc",
        "markdown", "markdown_inline", "query", "vim", "vimdoc",
        "typescript", "go", "python", "json", "yaml", "tsx",
        "css", "javascript", "regex",
        -- Node.js/Bun extras
        "jsdoc", "jsonc", "graphql", "proto",
      },
      highlight = { enable = true },
      indent = { enable = true },
    },
    config = function(_, opts)
      require("nvim-treesitter.configs").setup(opts)
    end,
  },

  -- Comment toggle (Cmd+/)
  { "numToStr/Comment.nvim", opts = {} },

  -- Autopairs
  { "windwp/nvim-autopairs", event = "InsertEnter", opts = {} },

  -- Surround
  { "kylechui/nvim-surround", version = "*", event = "VeryLazy", opts = {} },

  -- Multi-cursor (Cmd+D)
  {
    "smoka7/multicursors.nvim",
    event = "VeryLazy",
    opts = {},
  },

  -- Inc-rename (F2 with preview)
  { "smjonas/inc-rename.nvim", opts = {} },
}
