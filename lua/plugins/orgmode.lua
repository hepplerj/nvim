-- org-mode; same directory as the Doom Emacs config (org-directory)
return {
  "nvim-orgmode/orgmode",
  event = "VeryLazy",
  ft = { "org" },
  opts = {
    org_agenda_files = "~/Documents/org/**/*",
    org_default_notes_file = "~/Documents/org/inbox.org",
  },
}
