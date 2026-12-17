-- AI chat and inline assistant, see `:help codecompanion`
-- NOTE: Also depends on nvim-treesitter, which is added in `plugins.treesitter`
vim.pack.add {
  'https://github.com/nvim-lua/plenary.nvim',
  { src = 'https://github.com/olimorris/codecompanion.nvim', version = vim.version.range '^20.0.0' },
}

require('codecompanion').setup {
  interactions = {
    cli = {
      agent = 'claude_code',
      agents = {
        claude_code = {
          cmd = 'claude',
          args = {},
          resume_args = { '--continue' },
          description = 'Claude Code CLI',
          provider = 'terminal',
        },
      },
    },
  },
}
-- vim: ts=2 sts=2 sw=2 et
