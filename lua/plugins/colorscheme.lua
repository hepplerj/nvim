return {
  -- tell LazyVim the colorscheme so it doesn't load tokyonight first
  { "LazyVim/LazyVim", opts = { colorscheme = "duskfox" } },
  { "EdenEast/nightfox.nvim", lazy = false, priority = 1000 },
  { "kepano/flexoki-neovim", name = "flexoki" },
  {
    "mvllow/modes.nvim",
    config = function()
      require("modes").setup()
    end,
  },
}
