return {
  {
    'zbirenbaum/copilot.lua',
    cmd = 'Copilot',
    event = 'InsertEnter',
    config = function()
      require('copilot').setup({
        suggestion = { enabled = false },
        panel = { enabled = false },
      })
    end,
  },
  {
    'CopilotC-Nvim/CopilotChat.nvim',
    dependencies = {
      'zbirenbaum/copilot.lua',
      'nvim-lua/plenary.nvim',
    },
    cmd = { 'CopilotChat', 'CopilotChatToggle' },
    keys = {
      { '<leader>pc', '<cmd>CopilotChatToggle<cr>', desc = 'CopilotChat Toggle' },
      { '<leader>pe', '<cmd>CopilotChatExplain<cr>', mode = { 'n', 'v' }, desc = 'CopilotChat Explain' },
      { '<leader>pf', '<cmd>CopilotChatFix<cr>', mode = { 'n', 'v' }, desc = 'CopilotChat Fix' },
      { '<leader>pr', '<cmd>CopilotChatReview<cr>', mode = { 'n', 'v' }, desc = 'CopilotChat Review' },
    },
    config = function()
      require('CopilotChat').setup({})
    end,
  },
}
