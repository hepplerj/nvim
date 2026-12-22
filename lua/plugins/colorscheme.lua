return {
  -- disable LazyVim's built-in colorschemes so they can't sneak in
  { "folke/tokyonight.nvim", enabled = false },
  { "catppuccin/nvim", enabled = false },

  -- tell LazyVim to load warm-burnout-dark on startup
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "warm-burnout-dark",
    },
  },

  -- warm-burnout's Neovim files live in nvim/, so add it to rtp in `init`
  -- before LazyVim's priority-10000 config invokes :colorscheme
  {
    "felipefdl/warm-burnout",
    name = "warm-burnout",
    lazy = false,
    priority = 1000,
    init = function(plugin)
      vim.opt.rtp:append(plugin.dir .. "/nvim")
    end,
  },

  {
    "mvllow/modes.nvim",
    config = function()
      require("modes").setup()
    end,
  },
}
