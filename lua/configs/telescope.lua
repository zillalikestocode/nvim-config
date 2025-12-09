require("telescope").setup {
  defaults = {
    file_ignore_patterns = {
      ".git/",
      "node_modules/",
      "__pycache__/",
      ".venv/",
      ".env",
      ".DS_Store",
      "Thumbs.db",
    },
  },
  pickers = {
    find_files = {
      hidden = false,
    },
    live_grep = {
      additional_args = function(opts)
        return { "--hidden" }
      end,
    },
  },
}
