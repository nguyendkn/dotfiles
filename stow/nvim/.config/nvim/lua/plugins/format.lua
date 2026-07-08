return {
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    opts = {
      formatters_by_ft = {
        -- JS/TS: prettierd first, biome as fallback
        javascript = { "prettierd", "biome", stop_after_first = true },
        typescript = { "prettierd", "biome", stop_after_first = true },
        javascriptreact = { "prettierd", "biome", stop_after_first = true },
        typescriptreact = { "prettierd", "biome", stop_after_first = true },
        -- Bun projects: biome preferred (no prettier needed)
        -- Override in project .neoconf.json if using biome-only
        go = { "gofumpt", "goimports" },
        python = { "isort", "black" },
        lua = { "stylua" },
        json = { "prettierd", "biome", stop_after_first = true },
        yaml = { "prettierd" },
        markdown = { "prettierd" },
        css = { "prettierd" },
        html = { "prettierd" },
      },
      format_on_save = { timeout_ms = 500, lsp_fallback = true },
    },
  },
}
