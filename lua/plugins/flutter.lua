return {
  {
    "wa11breaker/flutter-bloc.nvim",
    dependencies = {
      "nvimtools/none-ls.nvim", -- Required for code actions
      -- "nvim-lua/plenary.nvim",
    },
    config = function()
      require("flutter-bloc").setup {
        bloc_type = "equatable",
        use_sealed_classes = false,
        enable_code_actions = true,
      }
    end,
  },
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "nvim-neotest/nvim-nio",
      "rcarriga/nvim-dap-ui",
    },
    event = "VeryLazy",
    config = function()
      -- require("dapui").setup()
      -- local dap, dapui = require "dap", require "dapui"
      -- dap.listeners.after.event_initialized["dapui_config"] = function()
      --   dapui.open()
      -- end
      -- dap.listeners.before.event_terminated["dapui_config"] = function()
      --   dapui.close()
      -- end
      -- dap.listeners.before.event_exited["dapui_config"] = function()
      --   dapui.close()
      -- end

      local sign = vim.fn.sign_define
      sign("DapBreakpoint", { text = "●", texthl = "DapBreakpoint", linehl = "", numhl = "" })
      sign("DapBreakpointCondition", { text = "●", texthl = "DapBreakpointCondition", linehl = "", numhl = "" })
      sign("DapLogPoint", { text = "◆", texthl = "DapLogPoint", linehl = "", numhl = "" })

      vim.keymap.set("n", "<leader>db", ':lua require("dap").toggle_breakpoint()<CR>')
      vim.keymap.set(
        "n",
        "<leader>dB",
        ':lua require("dap").set_breakpoint(vim.fn.input("Breakpoint Condition: "))<CR>'
      )
      vim.keymap.set("n", "<leader>dd", ':lua require("dap").continue()<CR>')
      vim.keymap.set("n", "<leader>do", ':lua require("dap").step_over()<CR>')
      vim.keymap.set("n", "<leader>di", ':lua require("dap").step_ito()<CR>')
    end,
  },
  {
    "nvim-flutter/flutter-tools.nvim",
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
        dev_log = {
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
          exception_breakpoints = {},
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
      vim.keymap.set("n", "<leader>fq", ":FlutterQuit<CR>", { desc = "Flutter Quit" })
      vim.keymap.set("n", "<leader>fl", ":FlutterLogToggle<CR>", { desc = "Flutter Log" })
      vim.keymap.set("n", "<leader>fD", ":FlutterDevices<CR>", { desc = "Flutter Devices" })
    end,
  },
}
