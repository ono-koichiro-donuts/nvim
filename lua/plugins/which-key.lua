return {
  {
    'folke/which-key.nvim',
    event = 'VeryLazy',
    config = function()
      local wk = require('which-key')
      wk.setup()
      wk.add({
        { '<leader>c',  group = 'Claude' },
        { '<leader>cc', desc = 'Toggle Claude Code' },
        { '<leader>cf', desc = 'Focus Claude Code' },
        { '<leader>cs', desc = 'Send selection to Claude', mode = 'v' },
        { '<leader>cA', desc = 'Add current file to context' },
        { '<leader>ca', desc = 'Diff accept' },
        { '<leader>cd', desc = 'Diff deny' },
        { '<leader>b',  desc = 'Buffers (snacks)' },
      })
    end,
  },
}
