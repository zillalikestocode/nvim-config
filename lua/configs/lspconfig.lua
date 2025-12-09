require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "ts_ls", "prismals", "gopls", "astro", "tailwindcss", "graphql" }
vim.lsp.enable(servers)
