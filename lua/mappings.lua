require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("i", "jj", "<ESC>")
map("n", "<leader><leader>", "<cmd> Telescope find_files <cr>")
map("n", "<S-l>", "<cmd> bnext <cr>")
map("n", "<S-h>", "<cmd> bprev <cr>")
map("n", "tt", "<cmd> lua require('base46').toggle_transparency() <cr>")
map("n", "<leader>ca", "<cmd> lua vim.lsp.buf.code_action() <cr>", { desc = "Code Action" })
map("n", "<leader>fd", "<cmd> Telescope diagnostics <cr>", { desc = "Find Diagnostics" })
map("n", "<leader>fe", function()
  require("telescope.builtin").diagnostics { severity = vim.diagnostic.severity.ERROR }
end, { desc = "Find error diagnostics" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
