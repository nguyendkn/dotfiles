return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    keys = {
      { "<M-j>", ":ToggleTerm<CR>", desc = "Cmd+J: Terminal" },
      { "<C-\\>", ":ToggleTerm<CR>", desc = "Toggle terminal" },
    },
    opts = {
      size = 20,
      open_mapping = [[<C-\>]],
      direction = "float",
      shade_terminals = true,
      float_opts = { border = "curved" },
    },
  },
}
