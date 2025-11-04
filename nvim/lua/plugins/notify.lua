return {
  "rcarriga/nvim-notify",
  opts = {
    timeout = 5000,
    stages = "fade_in_slide_out",
    background_colour = "#2E3440",
    top_down = false,
    render = "minimal",
    icons = {
      ERROR = "✖",
      WARN = "⚠",
      INFO = "ℹ",
      DEBUG = "🐞",
      TRACE = "✎",
    },
  },
}
