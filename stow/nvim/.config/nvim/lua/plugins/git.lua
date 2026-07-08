return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      signs = {
        add = { text = "▎" },
        change = { text = "▎" },
        delete = { text = "" },
        topdelete = { text = "" },
        changedelete = { text = "▎" },
        untracked = { text = "▎" },
      },
      on_attach = function(bufnr)
        local gs = require("gitsigns")
        local o = { buffer = bufnr }
        vim.keymap.set("n", "]h", gs.next_hunk, o)
        vim.keymap.set("n", "[h", gs.prev_hunk, o)
        vim.keymap.set("n", "<leader>gp", gs.preview_hunk, o)
        vim.keymap.set("n", "<leader>gb", gs.blame_line, o)
        vim.keymap.set("n", "<leader>gr", gs.reset_hunk, o)
        vim.keymap.set("n", "<leader>gs", gs.stage_hunk, o)
      end,
    },
  },
}
