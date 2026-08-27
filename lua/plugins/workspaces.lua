return {
  "natecraddock/workspaces.nvim",
  cmd = { "WorkspacesAdd", "WorkspacesOpen" },
  dependencies = { "nvim-telescope/telescope.nvim" },
  init = function()
    vim.keymap.set("n", "<Leader>fw", function()
      return require("telescope").extensions.workspaces.workspaces()
    end, { desc = "Find workspace" })
  end,
  config = function()
    require("telescope").load_extension("workspaces")
    require("workspaces").setup({
      path = vim.fs.normalize("~/dev/workspaces"),
      hooks = {
        open = function()
          vim.notify((" Switched to project: %s "):format(vim.fn.getcwd()))
          local local_nvimrc = vim.fn.getcwd() .. "/.nvimrc"
          if vim.secure.read(local_nvimrc) then
            vim.cmd.source(local_nvimrc)
          end
        end,
      },
    })
  end,
}
