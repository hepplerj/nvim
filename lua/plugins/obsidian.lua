-- obsidian
return {
  "obsidian-nvim/obsidian.nvim",
  version = "*",
  ft = "markdown",
  cmd = "Obsidian",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  opts = {
    legacy_commands = false,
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
    -- don't rewrite frontmatter (id/aliases/tags) on save
    frontmatter = {
      enabled = false,
    },
  },
  keys = {
    { "<leader>ch", "<cmd>Obsidian toggle_checkbox<cr>", desc = "Toggle checkbox" },
  },
}
