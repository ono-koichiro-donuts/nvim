return {
  {
    'coder/claudecode.nvim',
    dependencies = { 'folke/snacks.nvim' },
    config = function()
      require("claudecode").setup({
        env = {
          TERM = "xterm-256color",
          TERM_PROGRAM = "iTerm.app",
          NVIM = "", 
          LC_TERMINAL = "iTerm2",
        },
        terminal = {
          auto_insert = true,
        },
        diff_opts = {
          open_in_new_tab = true,
        },
      })
    end,
  },
}
