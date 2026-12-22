-- Make sure lazy is installed
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Plugins install
require('lazy').setup({
  -- colorschemes
  'tomasr/molokai',
  'ellisonleao/gruvbox.nvim',

  -- LSP
  'neovim/nvim-lspconfig',
  'ray-x/lsp_signature.nvim',
  'williamboman/mason-lspconfig.nvim',

  -- DAP
  'mfussenegger/nvim-dap',
  'rcarriga/nvim-dap-ui',
  'jay-babu/mason-nvim-dap.nvim',
  'nvim-neotest/nvim-nio', -- Required for DAP

  -- Linters
  'mfussenegger/nvim-lint',

  -- CMP core
  'hrsh7th/nvim-cmp',
  'hrsh7th/cmp-buffer',
  'hrsh7th/cmp-path',
  'hrsh7th/cmp-cmdline',
  'hrsh7th/cmp-nvim-lua',
  'hrsh7th/cmp-nvim-lsp',
  'onsails/lspkind.nvim',

  -- CMP snippets
  {'L3MON4D3/LuaSnip', version = "v2.*"},
  'saadparwaiz1/cmp_luasnip',
   "rafamadriz/friendly-snippets",

  -- Other
  'wakatime/vim-wakatime',                          -- Coding time
  'tpope/vim-surround',                             -- Vim surround keymaps
  'tpope/vim-commentary',                           -- Vim comment keymaps
  'ntpeters/vim-better-whitespace',                 -- Highlight extra whitespaces
  'windwp/nvim-autopairs',                          -- Place two parenthesises at once
  'tpope/vim-fugitive',                             -- Git commands
  'lukas-reineke/indent-blankline.nvim',            -- Improved indents
  'RRethy/vim-illuminate',                          -- Underline the same words
  'williamboman/mason.nvim',                        -- Package manager (LSP, DAP, etc.)
  'rcarriga/nvim-notify',                           -- Notifier windows
  'lewis6991/gitsigns.nvim',                        -- Git signs
  'norcalli/nvim-colorizer.lua',                    -- Highlight color codes
  'nvim-lua/plenary.nvim',                          -- Some functions
  'dstein64/vim-startuptime',                       -- Measure startup time
  'kyazdani42/nvim-web-devicons',                   -- Icons support
  'nvim-lualine/lualine.nvim',                      -- Status bar (icons support required)
  'goolord/alpha-nvim',                             -- Start screen (icons support required)
  'karb94/neoscroll.nvim',                          -- Scrolll animation
  'stevearc/conform.nvim',                          -- Formatter
  'junegunn/vim-easy-align',                        -- Aligner
  'nvim-treesitter/nvim-treesitter',                -- Better highlight
  'nvim-treesitter/nvim-treesitter-context',        -- Show code context at the top (e.g. show function head when its not visible)
  { "chrisgrieser/nvim-spider", lazy = true },

  { 'nvim-neo-tree/neo-tree.nvim',
    branch='v3.x',
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
      "MunifTanjim/nui.nvim",
      lazy = false,
    },
  },
  { 'folke/lazydev.nvim', ft = 'lua'},              -- Signature help in floating window
  { 'nvim-telescope/telescope.nvim', version = '*', dependencies = { 'nvim-lua/plenary.nvim' } },
  { 'akinsho/bufferline.nvim', version = '*'}, -- icons support required
  { 'akinsho/toggleterm.nvim', version = '*', config = true},
  { 'nvim-telescope/telescope-fzf-native.nvim', build = 'cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release -DCMAKE_POLICY_VERSION_MINIMUM=3.5 && cmake --build build --config Release && cmake --install build --prefix build' },
  { 'linux-cultist/venv-selector.nvim',
    dependencies = { "neovim/nvim-lspconfig", "mfussenegger/nvim-dap", { "nvim-telescope/telescope.nvim", branch = "0.1.x", dependencies = { "nvim-lua/plenary.nvim" } }, },
    ft = "python",
    -- keys = {{ ",v", "<cmd>VenvSelect<cr>"},}
    -- opts = {
	    -- search = {},
	    -- options = {}
    -- }
  },
  { 'Kohirus/cppassist.nvim',
    opt = true,
    ft = { "h", "cpp", "hpp", "c", "cc", "cxx" },
  },
  {
    'mikesmithgh/kitty-scrollback.nvim',
    enabled = true,
    lazy = true,
    cmd = { 'KittyScrollbackGenerateKittens', 'KittyScrollbackCheckHealth', 'KittyScrollbackGenerateCommandLineEditing' },
    event = { 'User KittyScrollbackLaunch' },
    -- version = '*', -- latest stable version, may have breaking changes if major version changed
    -- version = '^6.0.0', -- pin major version, include fixes and features that do not have breaking changes
  },
  {
    'MeanderingProgrammer/render-markdown.nvim',
    dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.nvim' },
  },
  {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      -- your configuration comes here
      -- or leave it empty to use the default settings
      -- refer to the configuration section below
    }
  }
})

