return {
  {
    'tpope/vim-fugitive',
    config = function()
      vim.api.nvim_create_user_command('Gd', function(opts)
        vim.cmd('Gdiffsplit ' .. opts.args)
      end, { nargs = '?', desc = 'Gdiffsplit shorthand' })
      vim.api.nvim_create_user_command('Gv', function(opts)
        vim.cmd('Gvdiffsplit ' .. opts.args)
      end, { nargs = '?', desc = 'Gvdiffsplit shorthand (always vertical)' })
    end,
  },
}