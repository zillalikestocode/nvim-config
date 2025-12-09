return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "nvim-neotest/nvim-nio",
      "rcarriga/nvim-dap-ui",
    },
    event = "VeryLazy",
    config = function()
      require("dapui").setup {
        icons = { expanded = "▾", collapsed = "▸" },
        layouts = {
          {
            elements = {
              { id = "scopes", size = 0.25 },
              "breakpoints",
              "stacks",
              "watches",
            },
            size = 10, -- columns
            position = "bottom",
          },
        },
      }
    end,
  },
  {
    "akinsho/flutter-tools.nvim",
    lazy = false,
    ft = { "dart" },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "stevearc/dressing.nvim", -- optional for vim.ui.select
    },
    config = function()
      require("flutter-tools").setup {
        flutter_path = "/Users/macbookprom1/development/flutter/bin/flutter",
        fvm = false,
        widget_guides = {
          enabled = true,
        },
        lsp = {
          settings = {
            showTodos = true,
            completeFunctionCalls = true,
            analysisExcludedFolders = { "build" },
            updateImportsOnRename = true,
          },
        },
        ui = {
          border = "rounded",
        },
        decorations = {
          statusline = {
            app_version = true,
            device = true,
          },
        },
        debugger = {
          enabled = true,
          run_via_dap = true,
          register_configurations = function(_)
            local dap = require "dap"
            dap.adapters.dart = {
              type = "executable",
              command = "flutter", -- if you're using fvm, you'll need to provide the full path to dart (dart.exe for windows users), or you could prepend the fvm command
              args = { "debug_adapter" },
            }
            dap.adapters.flutter = {
              type = "executable",
              command = "flutter", -- if you're using fvm, you'll need to provide the full path to flutter (flutter.bat for windows users), or you could prepend the fvm command
              args = { "debug_adapter" },
            }
            dap.configurations.dart = {
              {
                type = "dart",
                request = "launch",
                name = "Launch dart",
                dartSdkPath = "/Users/macbookprom1/development/flutter/bin/cache/dart-sdk/bin/dart", -- ensure this is correct
                flutterSdkPath = "/Users/macbookprom1/development/flutter/bin/flutter", -- ensure this is correct
                program = "${workspaceFolder}/lib/main.dart", -- ensure this is correct
                cwd = "${workspaceFolder}",
              },
              {
                type = "flutter",
                request = "launch",
                name = "Launch flutter",
                dartSdkPath = "/Users/macbookprom1/development/flutter/bin/cache/dart-sdk/bin/dart", -- ensure this is correct
                flutterSdkPath = "/Users/macbookprom1/development/flutter/bin/flutter", -- ensure this is correct
                program = "${workspaceFolder}/lib/main.dart", -- ensure this is correct
                cwd = "${workspaceFolder}",
              },
            }

            require("dap.ext.vscode").load_launchjs()
          end,
        },
      }
      vim.keymap.set("n", "<leader>fr", ":FlutterRun<CR>", { desc = "Flutter Run" })
      vim.keymap.set("n", "<leader>fR", ":FlutterRestart<CR>", { desc = "Flutter Hot Restart" })
    end,
  },
}
