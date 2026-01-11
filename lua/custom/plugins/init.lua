return {
  {
    'rose-pine/neovim',
    name = 'rose-pine',
  },
  {
    'bluz71/vim-moonfly-colors',
    name = 'moonfly',
    lazy = false,
    priority = 1000,
  },
  {
    'windwp/nvim-ts-autotag',
    requires = 'nvim-treesitter/nvim-treesitter',
    config = function()
      require('nvim-ts-autotag').setup()
    end,
  },
  {
    'christoomey/vim-tmux-navigator',
    cmd = {
      'TmuxNavigateLeft',
      'TmuxNavigateDown',
      'TmuxNavigateUp',
      'TmuxNavigateRight',
      'TmuxNavigatePrevious',
    },
    keys = {
      { '<C-h>', '<cmd><C-U>TmuxNavigateLeft<cr>' },
      { '<C-j>', '<cmd><C-U>TmuxNavigateDown<cr>' },
      { '<C-k>', '<cmd><C-U>TmuxNavigateUp<cr>' },
      { '<C-l>', '<cmd><C-U>TmuxNavigateRight<cr>' },
      { '<C-\\>', '<cmd><C-U>TmuxNavigatePrevious<cr>' },
    },
  },
  { 'nvim-neotest/nvim-nio' },
  {
    'nvim-neotest/neotest',
    dependencies = {
      'antoinemadec/FixCursorHold.nvim',
      'nvim-neotest/neotest-go',
    },
    config = function()
      require('neotest').setup {
        adapters = {
          require 'neotest-go',
        },
      }
      vim.keymap.set('n', '<leader>tt', "<cmd> lua require('neotest').run.run() <CR>", { noremap = true, silent = true, desc = 'Run nearest test' })
      vim.keymap.set(
        'n',
        '<leader>tf',
        "<cmd> lua require('neotest').run.run(vim.fn.expand('%')) <CR>",
        { noremap = true, silent = true, desc = 'Run tests in file' }
      )
      vim.keymap.set('n', '<leader>ts', "<cmd> lua require('neotest').summary.toggle() <CR>", { noremap = true, silent = true, desc = 'Toggle test summary' })
      vim.keymap.set(
        'n',
        '<leader>to',
        "<cmd> lua require('neotest').output.open({ enter = true }) <CR>",
        { noremap = true, silent = true, desc = 'Open test output' }
      )
      vim.keymap.set(
        'n',
        '<leader>td',
        "<cmd> lua require('neotest').run.run({ strategy = 'dap' }) <CR>",
        { noremap = true, silent = true, desc = 'Debug nearest test' }
      )
    end,
  },
}
