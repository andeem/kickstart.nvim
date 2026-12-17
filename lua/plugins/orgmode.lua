vim.pack.add {
  'https://github.com/nvim-orgmode/orgmode',
  'https://github.com/nvim-orgmode/org-bullets.nvim',
  'https://github.com/chipsenkbeil/org-roam.nvim',
}
require('orgmode').setup {
  org_agenda_files = '~/orgfiles/**/*',
  org_default_notes_file = '~/orgfiles/refile.org',
  org_startup_folded = 'content',
  org_capture_templates = {
    t = {
      description = 'Todo',
      template = '* TODO %?\n%U',
      target = '~/orgfiles/1-inbox.org',
    },
    l = {
      description = 'Link',
      template = '* %?\n%U\n  [[%x]]',
      target = '~/orgfiles/1-inbox.org',
    },
    r = {
      description = 'Lukulista',
      template = '* %?  :lukulista:\n%U\n  [[%x]]',
      target = '~/orgfiles/2-joskus.org',
    },
    k = {
      description = 'Referenssi',
      template = '* %?  :referenssi:\n%U\n  [[%x]]',
      target = '~/orgfiles/3-referenssit.org',
    },
  },
  org_todo_keywords = { 'TODO(t)', 'NEXT(n)', 'WAITING(w)', 'PROJECT(p)', '|', 'DONE(d)', 'CANCELLED(c)', 'PROJECT-DONE(o)' },
  org_hide_emphasis_markers = true,
  org_agenda_todo_ignore_scheduled = 'future',
  org_todo_repeat_to_state = 'NEXT',
  org_log_into_drawer = 'LOGBOOK',
  org_agenda_custom_commands = {
    n = {
      description = 'Seuraavat',
      types = require 'orgmode_agenda_commands',
    },
  },
}

-- NOTE: If you are using nvim-treesitter with ~ensure_installed = "all"~ option
-- add ~org~ to ignore_install
-- require('nvim-treesitter.configs').setup({
--   ensure_installed = 'all',
--   ignore_install = { 'org' },
-- })
require('org-bullets').setup()
require('org-roam').setup {
  directory = '~/orgroamfiles',
  -- optional
  org_files = {
    '~/orgfiles',
  },
}
