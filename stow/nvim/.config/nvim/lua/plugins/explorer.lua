return {
  {
    "nvim-tree/nvim-tree.lua",
    cmd = { "NvimTreeToggle", "NvimTreeFindFile" },
    keys = {
      { "<M-b>", ":NvimTreeToggle<CR>", desc = "Cmd+B: Sidebar" },
      { "<M-E>", ":NvimTreeFindFile<CR>", desc = "Cmd+Shift+E: Reveal" },
      { "<leader>e", ":NvimTreeToggle<CR>", desc = "Explorer" },
    },
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      view = { width = 30 },
      renderer = { group_empty = true, icons = { show = { git = true, folder = true, file = true } } },
      filters = { dotfiles = false },
      git = { enable = true },
      actions = { open_file = { quit_on_open = false } },
    },
  },
}
