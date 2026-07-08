return {
  -- Mason: install LSP servers + tools
  {
    "williamboman/mason.nvim",
    cmd = "Mason",
    build = ":MasonUpdate",
    opts = {
      ensure_installed = {
        "stylua", "gofumpt", "goimports", "black", "isort",
      },
    },
  },

  -- Bridge mason ↔ lspconfig
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = {
        "gopls", "pyright", "lua_ls",
        "yamlls", "jsonls", "marksman",
      },
    },
  },

  -- LSP config
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "williamboman/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      local lsp = require("lspconfig")
      local caps = require("cmp_nvim_lsp").default_capabilities()

      -- Keymaps on LSP attach
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local buf = args.buf
          local o = { buffer = buf }
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, o)
          vim.keymap.set("n", "gr", vim.lsp.buf.references, o)
          vim.keymap.set("n", "K", vim.lsp.buf.hover, o)
          vim.keymap.set("n", "<F2>", vim.lsp.buf.rename, o)
          vim.keymap.set("n", "<C-.>", vim.lsp.buf.code_action, o)
          vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, o)
          vim.keymap.set("n", "]d", vim.diagnostic.goto_next, o)
        end,
      })

      -- Server setups (vtsls + eslint configured in plugins/node.lua)
      lsp.gopls.setup { capabilities = caps }
      lsp.pyright.setup { capabilities = caps }
      lsp.yamlls.setup { capabilities = caps }
      lsp.jsonls.setup { capabilities = caps }
      lsp.marksman.setup { capabilities = caps }
      lsp.lua_ls.setup {
        capabilities = caps,
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            diagnostics = { globals = { "vim" } },
            workspace = { library = vim.api.nvim_get_runtime_file("", true) },
            telemetry = { enable = false },
          },
        },
      }
    end,
  },
}
