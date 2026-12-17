return {
  -- the colorscheme should be available when starting Neovim

  {
    "folke/tokyonight.nvim",
    lazy = false, -- make sure we load this during startup if it is your main colorscheme
    priority = 1000, -- make sure to load this before all the other start plugins
    config = function()
      -- load the colorscheme here
      vim.cmd([[colorscheme tokyonight]])
    end,
  },

  {
    "dstein64/vim-startuptime",
    -- lazy-load on a command
    cmd = "StartupTime",
    -- init is called during startup. Configuration for vim plugins typically should be set in an init function
    init = function()
      vim.g.startuptime_tries = 10
    end,
  },

  {
    "hrsh7th/nvim-cmp",
    -- load cmp on InsertEnter
    event = "InsertEnter",
    -- these dependencies will only be loaded when cmp loads
    -- dependencies are always lazy-loaded unless specified otherwise
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
    },
  },

  -- Search
  {  'ibhagwan/fzf-lua', opts = {'fzf-vim'}},
  
  -- Editorconfig per repo / sub-path
  { 'editorconfig/editorconfig-vim' },

  -- Renaming, copy etc
  -- { 'tpope/vim-eunuch' },

  -- Code completions etc
  { 'neoclide/coc.nvim', branch = 'release' },
  { 'antoinemadec/coc-fzf' },

  -- PHP namespace import
  { 'arnaud-lb/vim-php-namespace' },
  
  -- Testing
  { 'vim-test/vim-test' },

  -- Support local config files (exrc)
  { 'ii14/exrc.vim' },

  --- Go stuff for vim
  { 'fatih/vim-go' },
  -- { 'ray-x/go.nvim'
  -- { 'ray-x/guihua.lua' -- recommended if need floating window support
  -- { 'neovim/nvim-lspconfig'
  -- { 'nvim-treesitter/nvim-treesitter'

}
