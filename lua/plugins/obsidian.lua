-- obsidian
return {
  "obsidian-nvim/obsidian.nvim",
  version = "*",
  ft = "markdown",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  opts = {
    workspaces = {
      {
        name = "research",
        path = vim.fn.expand("~/Central"),
      },
    },
    completion = {
      min_chars = 2,
      match_case = false,
    },
  },
  keys = {
    { "<leader>ch", "<cmd>Obsidian toggle_checkbox<cr>", desc = "Toggle checkbox" },
  },
}
