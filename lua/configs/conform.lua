local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    css = { "prettierd" },
    html = { "prettierd" },
    javascript = { "prettierd" },
    javascriptreact = { "prettierd" },
    typescript = { "prettierd" },
    dart = { "dart_format" },
    typescriptreact = { "prettierd" },
    json = { "prettierd" },
    astro = { "prettierd" },
    prisma = { "lsp" },
    go = { "gofmt" },
  },
  formatters = {
    prettier = {
      args = function(self, ctx)
        if vim.endswith(ctx.filename, ".astro") then
          return {
            "--stdin-filepath",
            "$FILENAME",
            "--plugin",
            "prettier-plugin-astro",
            "--plugin",
            "prettier-plugin-tailwindcss",
          }
        end

        if vim.endswith(ctx.filename, ".prisma") then
          return { "--stdin-filepath", "$FILENAME", "--plugin", "prettier-plugin-prisma" }
        end
        return { "--stdin-filepath", "$FILENAME", "--plugin", "prettier-plugin-tailwindcss" }
      end,
    },
  },

  format_on_save = {
    -- These options will be passed to conform.format()
    timeout_ms = 2000,
    lsp_fallback = true,
  },
}

return options
