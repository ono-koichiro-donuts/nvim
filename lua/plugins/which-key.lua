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
        { '<leader>p',  group = 'CopilotChat' },
        { '<leader>pc', desc = 'CopilotChat Toggle' },
        { '<leader>pe', desc = 'CopilotChat Explain', mode = { 'n', 'v' } },
        { '<leader>pf', desc = 'CopilotChat Fix', mode = { 'n', 'v' } },
        { '<leader>pr', desc = 'CopilotChat Review', mode = { 'n', 'v' } },
        { '<leader>b',  desc = 'Buffers (snacks)' },
      })
    end,
  },
}
