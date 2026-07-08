return {
  -- ══════════════════════════════════════
  -- Bun + Node.js LSP, linting, formatting, debugging
  -- ══════════════════════════════════════

  -- vtsls: TypeScript/JS LSP (replaces ts_ls — better monorepo, Bun support)
  -- Auto-detected: activates for .ts/.js/.tsx/.jsx files
  {
    "williamboman/mason-lspconfig.nvim",
    opts = {
      ensure_installed = {
        "vtsls", -- replaces ts_ls
      },
    },
  },

  -- Mason tools for Bun/Node
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        "eslint_d",   -- fast eslint daemon
        "biome",      -- Bun-native formatter/linter
        "js-debug-adapter", -- DAP for Node.js/Bun
        "prettierd",  -- already in format.lua, listed for clarity
      },
    },
  },

  -- vtsls LSP config
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        vtsls = {
          settings = {
            typescript = {
              inlayHints = {
                parameterNames = { enabled = "all" },
                functionLikeReturnTypes = { enabled = true },
                variableTypes = { enabled = true },
              },
              preferences = {
                importModuleSpecifier = "relative",
                importModuleSpecifierEnding = "minimal",
              },
              suggest = {
                includeAutomaticOptionalChainCompletions = true,
              },
            },
            javascript = {
              inlayHints = {
                parameterNames = { enabled = "all" },
                functionLikeReturnTypes = { enabled = true },
                variableTypes = { enabled = true },
              },
            },
            vtsls = {
              autoUseWorkspaceTsdk = true,
              experimental = {
                completion = {
                  enableServerSideFuzzyMatch = true,
                },
              },
            },
          },
        },
      },
    },
  },

  -- ESLint diagnostics
  {
    "neovim/nvim-lspconfig",
    config = function()
      local lsp = require("lspconfig")
      local caps = require("cmp_nvim_lsp").default_capabilities()

      -- eslint_d — fast eslint daemon
      -- Auto-starts for .ts/.js/.tsx/.jsx/.vue/.svelte with eslint config
      lsp.eslint.setup {
        capabilities = caps,
        on_attach = function(client, bufnr)
          -- Auto-fix on save
          vim.api.nvim_create_autocmd("BufWritePre", {
            buffer = bufnr,
            command = "EslintFixAll",
          })
        end,
        settings = {
          -- Use eslint_d (faster than eslint)
          codeActionOnSave = { enable = true, mode = "all" },
        },
      }
    end,
  },

  -- DAP: Debug Adapter Protocol for Node.js/Bun
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "williamboman/mason.nvim",
    },
    config = function()
      local dap = require("dap")

      -- Node.js debug adapter (js-debug-adapter via mason)
      dap.adapters["pwa-node"] = {
        type = "server",
        host = "localhost",
        port = "${port}",
        executable = {
          command = "node",
          args = {
            vim.fn.stdpath("data")
              .. "/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js",
            "${port}",
          },
        },
      }

      -- Node.js configurations
      dap.configurations.javascript = {
        {
          type = "pwa-node",
          request = "launch",
          name = "Launch file",
          program = "${file}",
          cwd = "${workspaceFolder}",
        },
        {
          type = "pwa-node",
          request = "launch",
          name = "Launch file (Bun)",
          runtimeExecutable = "bun",
          runtimeArgs = { "run", "${file}" },
          cwd = "${workspaceFolder}",
        },
        {
          type = "pwa-node",
          request = "attach",
          name = "Attach",
          processId = require("dap.utils").pick_process,
          cwd = "${workspaceFolder}",
        },
      }

      -- TypeScript uses same configs as JavaScript
      dap.configurations.typescript = dap.configurations.javascript
    end,
  },

  -- DAP UI
  {
    "rcarriga/nvim-dap-ui",
    dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
    opts = {},
    config = function(_, opts)
      local dap = require("dap")
      local dapui = require("dapui")
      dapui.setup(opts)

      -- Auto-open/close DAP UI
      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close()
      end
      dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close()
      end
    end,
    keys = {
      { "<leader>du", function() require("dapui").toggle() end, desc = "Debug UI" },
      { "<leader>dc", function() require("dap").continue() end, desc = "Debug continue (F5)" },
      { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Breakpoint (F9)" },
      { "<leader>dO", function() require("dap").step_over() end, desc = "Step over (F10)" },
      { "<leader>di", function() require("dap").step_into() end, desc = "Step into (F11)" },
      { "<leader>do", function() require("dap").step_out() end, desc = "Step out (Shift+F11)" },
      { "<leader>dq", function() require("dap").close() end, desc = "Debug quit (Shift+F5)" },
    },
  },

  -- Package.json support
  {
    "vuki656/package-info.nvim",
    ft = "json",
    dependencies = { "MunifTanjim/nui.nvim" },
    opts = {},
  },
}
