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
    prisma = { "prismaFmt" },
    go = { "gofmt" },
  },
  formatters = {
    prismaFmt = {
      command = "npx",
      args = { "prisma", "format" },
      -- Alternatively if Prisma CLI is installed globally:
      -- command = "prisma",
      -- args = { "format" },
      stdin = false,
      cwd = require("conform.util").root_file {
        "package.json",
        "prisma/schema.prisma",
      },
    },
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
        return { "--stdin-filepath", "$FILENAME", "--plugin", "prettier-plugin-tailwindcss" }
      end,
    },
  },

  format_on_save = {
    -- These options will be passed to conform.format()
    timeout_ms = 2000,
    lsp_fallback = "fallback",
  },
}

return options
