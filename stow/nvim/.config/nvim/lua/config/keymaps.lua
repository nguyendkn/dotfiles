-- VSCode-style keymaps
-- Cmd key → <M-...> via iTerm2 Dynamic Profile "Neovim"
-- Space leader as fallback (which-key discoverable)
local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Leader
vim.g.mapleader = " "
map("n", "<Space>", "<Nop>", opts)

-- ══════════════════════════════════════
-- Cmd key mappings (via iTerm2 escape sequences)
-- ══════════════════════════════════════

-- File operations (Cmd+key → <M-key>)
map("n", "<M-p>", function() require("telescope.builtin").find_files() end, { desc = "Cmd+P: Find files" })
map("n", "<M-s>", ":w<CR>", { desc = "Cmd+S: Save" })
map("n", "<M-w>", ":bdelete<CR>", { desc = "Cmd+W: Close buffer" })
map("n", "<M-T>", function() require("telescope.builtin").oldfiles() end, { desc = "Cmd+Shift+T: Recent" })
map("n", "<M-n>", ":enew<CR>", { desc = "Cmd+N: New buffer" })
map("n", "<M-E>", ":NvimTreeToggle<CR>", { desc = "Cmd+Shift+E: Explorer" })

-- Search (Cmd+key → <M-key>)
map("n", "<M-f>", "/", { desc = "Cmd+F: Find" })
map("n", "<M-h>", ":%s/", { desc = "Cmd+H: Replace" })
map("n", "<M-F>", function() require("telescope.builtin").live_grep() end, { desc = "Cmd+Shift+F: Grep" })

-- Editor
map("n", "<M-d>", "<cmd>MCstart<CR>", { desc = "Cmd+D: Multi-cursor" })
map("v", "<M-d>", "<cmd>MCstart<CR>", { desc = "Cmd+D: Multi-cursor" })
map("n", "<M-/>", "gcc", { desc = "Cmd+/: Toggle comment", remap = true })
map("v", "<M-/>", "gc", { desc = "Cmd+/: Toggle comment", remap = true })
map("n", "<M-K>", "dd", { desc = "Cmd+Shift+K: Delete line" })
map("n", "<M-\\>", ":vsplit<CR>", { desc = "Cmd+\\: Split vertical" })

-- Navigation
map("n", "<M-g>", ":", { desc = "Cmd+G: Go to line" })
map("n", "<M-O>", function() require("telescope.builtin").lsp_document_symbols() end, { desc = "Cmd+Shift+O: Symbols" })

-- Panel/Layout
map("n", "<M-b>", ":NvimTreeToggle<CR>", { desc = "Cmd+B: Sidebar" })
map("n", "<M-j>", ":ToggleTerm<CR>", { desc = "Cmd+J: Terminal" })

-- Buffer switching (Cmd+1-9)
for i = 1, 9 do
  map("n", "<M-" .. i .. ">", i .. "gt", { desc = "Cmd+" .. i .. ": Buffer " .. i })
end

-- ══════════════════════════════════════
-- Native vim keymaps (LSP — no Cmd needed)
-- ══════════════════════════════════════
map("n", "gd", vim.lsp.buf.definition, { desc = "F12: Go to definition" })
map("n", "gr", vim.lsp.buf.references, { desc = "Shift+F12: References" })
map("n", "K", vim.lsp.buf.hover, { desc = "Hover" })
map("n", "<F2>", vim.lsp.buf.rename, { desc = "F2: Rename" })
map("n", "<C-.>", vim.lsp.buf.code_action, { desc = "Cmd+.: Code action" })
map("n", "[d", vim.diagnostic.goto_prev, { desc = "F8: Prev diagnostic" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "F8: Next diagnostic" })

-- ══════════════════════════════════════
-- Move lines (Alt+j/k — VSCode Alt+Up/Down)
-- ══════════════════════════════════════
map("n", "<A-j>", ":m .+1<CR>==", opts)
map("n", "<A-k>", ":m .-2<CR>==", opts)
map("v", "<A-j>", ":m '>+1<CR>gv=gv", opts)
map("v", "<A-k>", ":m '<-2<CR>gv=gv", opts)

-- ══════════════════════════════════════
-- Debug (F5/F9/F10/F11 — VSCode parity)
-- ══════════════════════════════════════
map("n", "<F5>", function() require("dap").continue() end, { desc = "F5: Debug continue" })
map("n", "<F9>", function() require("dap").toggle_breakpoint() end, { desc = "F9: Toggle breakpoint" })
map("n", "<F10>", function() require("dap").step_over() end, { desc = "F10: Step over" })
map("n", "<F11>", function() require("dap").step_into() end, { desc = "F11: Step into" })
map("n", "<S-F11>", function() require("dap").step_out() end, { desc = "Shift+F11: Step out" })
map("n", "<S-F5>", function() require("dap").close() end, { desc = "Shift+F5: Stop debug" })

-- ══════════════════════════════════════
-- Space leader (which-key discoverable fallback)
-- ══════════════════════════════════════
map("n", "<leader>ff", function() require("telescope.builtin").find_files() end, { desc = "Find files" })
map("n", "<leader>fg", function() require("telescope.builtin").live_grep() end, { desc = "Grep" })
map("n", "<leader>fb", function() require("telescope.builtin").buffers() end, { desc = "Buffers" })
map("n", "<leader>fo", function() require("telescope.builtin").oldfiles() end, { desc = "Recent files" })
map("n", "<leader>fs", function() require("telescope.builtin").lsp_document_symbols() end, { desc = "Symbols" })
map("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Explorer" })
map("n", "<leader>F", function() require("conform").format({ lsp_fallback = true }) end, { desc = "Format" })

-- Git
map("n", "<leader>gg", ":LazyGit<CR>", { desc = "LazyGit" })
map("n", "<leader>gp", function() require("gitsigns").preview_hunk() end, { desc = "Preview hunk" })
map("n", "<leader>gb", function() require("gitsigns").blame_line() end, { desc = "Blame line" })
map("n", "<leader>gr", function() require("gitsigns").reset_hunk() end, { desc = "Reset hunk" })

-- ══════════════════════════════════════
-- Misc
-- ══════════════════════════════════════
map("n", "<Esc>", ":nohlsearch<CR>", opts)
map("n", "<leader>y", '"+y', { desc = "Yank to clipboard" })
map("v", "<leader>y", '"+y', { desc = "Yank to clipboard" })
map("n", "<C-\\>", ":ToggleTerm<CR>", { desc = "Toggle terminal" })
