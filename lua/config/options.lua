-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Explicitly set background so Neovim's async TUI OSC 11 background detection
-- doesn't flip 'background' after startup and reset single-variant themes to default.
vim.opt.background = "dark"
