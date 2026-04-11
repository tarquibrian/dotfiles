return {
  {
    "wojciech-kulik/xcodebuild.nvim",
    ft = { "swift", "objc", "objcpp" },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-treesitter/nvim-treesitter",
      "folke/snacks.nvim",
    },
    opts = {
      restore_on_start = false,
      show_build_progress_bar = true,
      code_coverage = {
        enabled = true,
      },
      logs = {
        auto_open_on_failed_build = true,
        auto_open_on_failed_tests = true,
        auto_close_on_success_build = false,
        auto_focus = true,
        open_command = "silent botright 16split {path}",
        logs_formatter = (vim.fn.executable("xcbeautify") == 1)
            and "xcbeautify --disable-colored-output --disable-logging"
          or "",
      },
      integrations = {
        telescope_nvim = { enabled = false },
        snacks_nvim = {
          enabled = true,
          layout = { preset = "ivy" },
        },
        fzf_lua = { enabled = false },
        xcode_build_server = {
          enabled = true,
          guess_scheme = false,
        },
      },
      project_manager = {
        guess_target = true,
        -- Desactivar la actualizacion automatica del .pbxproj
        -- porque xcp falla con archivos nuevos o no mapeados al target.
        should_update_project = function(path)
          return false
        end,
      },
    },
    keys = {
      { "<leader>X", "<cmd>XcodebuildPicker<cr>", desc = "Xcodebuild Actions" },
      { "<leader>xf", "<cmd>XcodebuildProjectManager<cr>", desc = "Project Manager Actions" },
      { "<leader>xb", "<cmd>XcodebuildBuild<cr>", desc = "Build Project" },
      { "<leader>xB", "<cmd>XcodebuildBuildForTesting<cr>", desc = "Build For Testing" },
      { "<leader>xr", "<cmd>XcodebuildBuildRun<cr>", desc = "Build and Run" },
      { "<leader>xt", "<cmd>XcodebuildTest<cr>", desc = "Run Tests" },
      { "<leader>xT", "<cmd>XcodebuildTestClass<cr>", desc = "Run Current Test Class" },
      { "<leader>x.", "<cmd>XcodebuildTestRepeat<cr>", desc = "Repeat Last Test Run" },
      { "<leader>xl", "<cmd>XcodebuildToggleLogs<cr>", desc = "Toggle Xcodebuild Logs" },
      { "<leader>xc", "<cmd>XcodebuildToggleCodeCoverage<cr>", desc = "Toggle Code Coverage" },
      { "<leader>xC", "<cmd>XcodebuildShowCodeCoverageReport<cr>", desc = "Show Coverage Report" },
      { "<leader>xe", "<cmd>XcodebuildTestExplorerToggle<cr>", desc = "Toggle Test Explorer" },
      { "<leader>xs", "<cmd>XcodebuildFailingSnapshots<cr>", desc = "Show Failing Snapshots" },
      { "<leader>xS", "<cmd>XcodebuildSelectScheme<cr>", desc = "Select Scheme" },
      { "<leader>xp", "<cmd>XcodebuildPreviewGenerateAndShow<cr>", desc = "Generate Preview" },
      { "<leader>x<cr>", "<cmd>XcodebuildPreviewToggle<cr>", desc = "Toggle Preview" },
      { "<leader>xd", "<cmd>XcodebuildSelectDevice<cr>", desc = "Select Device" },
      { "<leader>xx", "<cmd>XcodebuildQuickfixLine<cr>", desc = "Quickfix Line" },
      { "<leader>xa", "<cmd>XcodebuildCodeActions<cr>", desc = "Code Actions" },
      { "<leader>ix", "<cmd>XcodebuildPicker<cr>", desc = "iOS Actions" },
      { "<leader>ib", "<cmd>XcodebuildBuild<cr>", desc = "iOS Build" },
      { "<leader>ic", "<cmd>XcodebuildCleanBuild<cr>", desc = "iOS Clean Build" },
      { "<leader>ir", "<cmd>XcodebuildBuildRun<cr>", desc = "iOS Build and Run" },
      { "<leader>il", "<cmd>XcodebuildToggleLogs<cr>", desc = "iOS Logs" },
      { "<leader>is", "<cmd>XcodebuildSelectDevice<cr>", desc = "iOS Select Device" },
      { "<leader>iS", "<cmd>XcodebuildSelectScheme<cr>", desc = "iOS Select Scheme" },
    },
  },
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "wojciech-kulik/xcodebuild.nvim",
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
    },
    keys = {
      {
        "<leader>dd",
        function()
          local ok, dap = pcall(require, "xcodebuild.integrations.dap")
          if ok then
            dap.build_and_debug()
          else
            vim.notify("xcodebuild.nvim not loaded. Open a Swift file first.", vim.log.levels.WARN)
          end
        end,
        desc = "Build and Debug",
      },
      {
        "<leader>dr",
        function()
          local ok, dap = pcall(require, "xcodebuild.integrations.dap")
          if ok then
            dap.debug_without_build()
          end
        end,
        desc = "Debug Without Building",
      },
      {
        "<leader>dt",
        function()
          local ok, dap = pcall(require, "xcodebuild.integrations.dap")
          if ok then
            dap.debug_tests()
          end
        end,
        desc = "Debug Tests",
      },
      {
        "<leader>dT",
        function()
          local ok, dap = pcall(require, "xcodebuild.integrations.dap")
          if ok then
            dap.debug_class_tests()
          end
        end,
        desc = "Debug Class Tests",
      },
      {
        "<leader>db",
        function()
          local ok, dap = pcall(require, "xcodebuild.integrations.dap")
          if ok then
            dap.toggle_breakpoint()
          end
        end,
        desc = "Toggle Breakpoint",
      },
      {
        "<leader>dB",
        function()
          local ok, dap = pcall(require, "xcodebuild.integrations.dap")
          if ok then
            dap.toggle_message_breakpoint()
          end
        end,
        desc = "Toggle Message Breakpoint",
      },
      {
        "<leader>dx",
        function()
          local ok, dap = pcall(require, "xcodebuild.integrations.dap")
          if ok then
            dap.terminate_session()
          end
        end,
        desc = "Terminate Debugger",
      },
      {
        "<leader>du",
        function()
          require("dapui").toggle()
        end,
        desc = "Toggle DAP UI",
      },
    },
    config = function()
      local ok, xcodebuild_dap = pcall(require, "xcodebuild.integrations.dap")
      if ok then
        xcodebuild_dap.setup()
      end
    end,
  },
  {
    "rcarriga/nvim-dap-ui",
    dependencies = { "mfussenegger/nvim-dap" },
    opts = {
      layouts = {
        {
          elements = {
            { id = "scopes", size = 0.4 },
            { id = "breakpoints", size = 0.2 },
            { id = "stacks", size = 0.2 },
            { id = "watches", size = 0.2 },
          },
          position = "left",
          size = 40,
        },
        {
          elements = {
            { id = "repl", size = 0.5 },
            { id = "console", size = 0.5 },
          },
          position = "bottom",
          size = 12,
        },
      },
    },
    config = function(_, opts)
      local dap = require("dap")
      local dapui = require("dapui")

      dapui.setup(opts)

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
  },
  {
    "folke/which-key.nvim",
    optional = true,
    opts = {
      spec = {
        { "<leader>x", group = "Xcodebuild", icon = "" },
        { "<leader>i", group = "iOS", icon = "󰄜" },
        { "<leader>d", group = "Debug", icon = "" },
        -- Iconos para acciones individuales
        { "<leader>ix", icon = "󰘳" },
        { "<leader>ib", icon = "󱁤" },
        { "<leader>ic", icon = "󰃢" },
        { "<leader>ir", icon = "󰐊" },
        { "<leader>il", icon = "󰠲" },
        { "<leader>is", icon = "󰄜" },
        { "<leader>iS", icon = "󱂬" },
      },
    },
  },
}
