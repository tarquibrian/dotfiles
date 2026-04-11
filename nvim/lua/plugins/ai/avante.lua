return {
  "yetone/avante.nvim",
  enabled = false,
  build = vim.fn.has("win32") ~= 0 and "powershell -ExecutionPolicy Bypass -File Build.ps1 -BuildFromSource false"
    or "make",
  event = "VeryLazy",
  version = false,
  ---@module 'avante'
  ---@type avante.Config
  opts = {
    windows = {
      wrap = true,
      width = 20,
      position = "left",
      sidebar_header = {
        enabled = false, -- true, false to enable/disable the header
        align = "left", -- left, center, right for title
        rounded = false,
      },
      input = {
        prefix = "> ",
        height = 10, -- Height of the input window in vertical layout
      },
      ask = {
        floating = false, -- Open the 'AvanteAsk' prompt in a floating window
        start_insert = false, -- Start insert mode when opening the ask window
        border = "rounded",
        ---@type "ours" | "theirs"
        focus_on_apply = "ours", -- which diff to focus after applying
      },
    },
    provider = "openrouter",
    providers = {
      ["MiniMax M2"] = {
        __inherited_from = "openai",
        endpoint = "https://openrouter.ai/api/v1",
        model = "minimax/minimax-m2.5",
        api_key_name = "OPENROUTER_API_KEY",
        timeout = 30000,
        extra_request_body = {
          temperature = 0.75,
          max_tokens = 32768,
        },
      },
      ["ZAI"] = {
        __inherited_from = "openai",
        endpoint = "https://api.z.ai/api/coding/pass/v4",
        model = "glm-4.6",
        api_key_name = "ZAI_API_KEY",
        -- timeout = 20000,
        -- extra_request_body = {
        --   temperature = 0.75,
        --   max_tokens = 32768,
        -- },
      },
      ["MiniMax: M2"] = {
        __inherited_from = "openai",
        endpoint = "https://api.minimax.io/anthropic/v1",
        model = "MiniMax-M2",
        api_key_name = "MINIMAX_API_KEY",
        timeout = 20000,
        -- extra_request_body = {
        --   temperature = 0.75,
        --   max_tokens = 32768,
        -- },
      },
      ["openrouter"] = {
        __inherited_from = "openai",
        endpoint = "https://openrouter.ai/api/v1",
        model = "x-ai/grok-4-fast:free",
        api_key_name = "OPENROUTER_API_KEY",
        timeout = 30000,
        extra_request_body = {
          temperature = 0.75,
          max_tokens = 32768,
        },
      },
      -- ["MiniMax M2"] = {
      --   __inherited_from = "openai",
      --   endpoint = "https://openrouter.ai/api/v1",
      --   model = "minimax/minimax-m2:free",
      --   api_key_name = "OPENROUTER_API_KEY",
      --   -- timeout = 30000,
      --   -- extra_request_body = {
      --   --   temperature = 0.75,
      --   --   max_tokens = 32768,
      --   -- },
      -- },
      ["OpenAI: GPT-5"] = {
        __inherited_from = "openai",
        endpoint = "https://openrouter.ai/api/v1",
        model = "openai/gpt-5",
        api_key_name = "OPENROUTER_API_KEY",
        timeout = 30000,
      },
      ["OpenAI: GPT-4.1 Mini"] = {
        __inherited_from = "openai",
        endpoint = "https://openrouter.ai/api/v1",
        model = "openai/gpt-4.1-mini",
        api_key_name = "OPENROUTER_API_KEY",
        timeout = 30000,
      },
      ["OpenAI: GPT-4o-Mini"] = {
        __inherited_from = "openai",
        endpoint = "https://openrouter.ai/api/v1",
        model = "openai/gpt-4o-mini",
        api_key_name = "OPENROUTER_API_KEY",
        timeout = 30000,
      },
      ["OpenAI: GPT-5 Mini"] = {
        __inherited_from = "openai",
        endpoint = "https://openrouter.ai/api/v1",
        model = "openai/gpt-5-mini",
        api_key_name = "OPENROUTER_API_KEY",
        timeout = 30000,
      },
      ["xAI: Grok 4 Fast (Free)"] = {
        __inherited_from = "openai",
        endpoint = "https://openrouter.ai/api/v1",
        -- model = "openai/gpt-5",
        model = "x-ai/grok-4-fast:free",
        api_key_name = "OPENROUTER_API_KEY",
        timeout = 30000,
      },
      ["xAI: Grok Code Fast 1"] = {
        __inherited_from = "openai",
        endpoint = "https://openrouter.ai/api/v1",
        model = "x-ai/grok-code-fast-1",
        api_key_name = "OPENROUTER_API_KEY",
        timeout = 30000,
      },
      ["Google: Gemini 2.5 Flash"] = {
        __inherited_from = "openai",
        endpoint = "https://openrouter.ai/api/v1",
        model = "google/gemini-2.5-flash",
        api_key_name = "OPENROUTER_API_KEY",
        timeout = 30000,
      },
      ["Google: Gemini 2.5 Pro"] = {
        __inherited_from = "openai",
        endpoint = "https://openrouter.ai/api/v1",
        model = "google/gemini-2.5-pro",
        api_key_name = "OPENROUTER_API_KEY",
        timeout = 30000,
      },
      ["Deepseek: Deepseek V3.1 (Free)"] = {
        __inherited_from = "openai",
        endpoint = "https://openrouter.ai/api/v1",
        model = "deepseek/deepseek-chat-v3.1:free",
        api_key_name = "OPENROUTER_API_KEY",
        timeout = 30000,
      },
      ["Deepseek: Deepseek R1 0528 (Free)"] = {
        __inherited_from = "openai",
        endpoint = "https://openrouter.ai/api/v1",
        model = "deepseek/deepseek-r1-0528:free",
        api_key_name = "OPENROUTER_API_KEY",
        timeout = 30000,
      },
      ["Deepseek: Deepseek R1 (Free)"] = {
        __inherited_from = "openai",
        endpoint = "https://openrouter.ai/api/v1",
        model = "deepseek/deepseek-r1:free",
        api_key_name = "OPENROUTER_API_KEY",
        timeout = 30000,
      },
      claude = {
        endpoint = "https://api.anthropic.com",
        model = "claude-sonnet-4-20250514",
        timeout = 30000,
        extra_request_body = {
          temperature = 0.75,
          max_tokens = 20480,
        },
      },
      moonshot = {
        endpoint = "https://api.moonshot.ai/v1",
        model = "kimi-k2-0711-preview",
        timeout = 30000,
        extra_request_body = {
          temperature = 0.75,
          max_tokens = 32768,
        },
      },
    },
  },
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    --- The below dependencies are optional,
    "nvim-mini/mini.pick", -- for file_selector provider mini.pick
    "nvim-telescope/telescope.nvim", -- for file_selector provider telescope
    "hrsh7th/nvim-cmp", -- autocompletion for avante commands and mentions
    "ibhagwan/fzf-lua", -- for file_selector provider fzf
    "stevearc/dressing.nvim", -- for input provider dressing
    "folke/snacks.nvim", -- for input provider snacks
    "nvim-tree/nvim-web-devicons", -- or echasnovski/mini.icons
    "zbirenbaum/copilot.lua", -- for providers='copilot'
    {
      "HakonHarnes/img-clip.nvim",
      event = "VeryLazy",
      opts = {
        default = {
          embed_image_as_base64 = false,
          prompt_for_file_name = false,
          drag_and_drop = {
            insert_mode = true,
          },
          use_absolute_path = true,
        },
      },
    },
    {
      "MeanderingProgrammer/render-markdown.nvim",
      opts = {
        file_types = { "markdown", "Avante" },
      },
      ft = { "markdown", "Avante" },
    },
  },
}
