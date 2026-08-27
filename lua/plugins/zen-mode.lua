return {
  "folke/zen-mode.nvim",
  opts = {
    window = {
      backdrop = 0.95,
      width = 120,
      height = 1,
      options = {
        -- Enable wrapping and other writing-friendly options
        wrap = true,
        linebreak = true,
      },
    },
    plugins = {
      options = {
        enabled = true,
        ruler = false,
        showcmd = false,
      },
      gitsigns = { enabled = false },
      tmux = { enabled = false },
    },
    on_open = function()
      vim.cmd("TWEnable")
    end,
    on_close = function()
      vim.cmd("TWDisable")
    end,
  },
}
