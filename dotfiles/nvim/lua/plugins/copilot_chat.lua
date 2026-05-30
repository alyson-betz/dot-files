return {
  "CopilotC-Nvim/CopilotChat.nvim",
  dependencies = {
    { "zbirenbaum/copilot.lua" },   -- required
    { "nvim-lua/plenary.nvim" },    -- required
  },
  build = "make tiktoken",
  opts = {
      model = "claude-haiku-4.5",
},                        -- default settings
}

