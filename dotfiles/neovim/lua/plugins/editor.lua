-- ============================================================================
-- Editor Plugins Configuration
-- ============================================================================

return {
  -- ============================================================================
  -- File Tree: NvimTree
  -- ============================================================================
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("nvim-tree").setup({
        renderer = {
          indent_markers = {
            enable = true,
          },
        },
      })
    end,
  },

  -- ============================================================================
  -- Vim Test (uses snacks.terminal floating window)
  -- ============================================================================
  {
    "vim-test/vim-test",
    config = function()
      _G.SnacksTestStrategy = function(cmd)
        Snacks.terminal.open(cmd, {
          auto_close = false,
          interactive = true,
          win = {
            position = "float",
            width = 0.6,
            height = 0.4,
            row = 1,
            col = math.floor(vim.o.columns * 0.4),
            border = "rounded",
          },
        })
      end

      vim.cmd([[
function! CustomSnacksStrategy(cmd)
  call v:lua.SnacksTestStrategy(a:cmd)
endfunction

let g:test#custom_strategies = {'custom_snacks': function('CustomSnacksStrategy')}
let g:test#strategy = 'custom_snacks'
      ]])
    end,
  },

  -- ============================================================================
  -- Vim Slime: Send code to REPL
  -- ============================================================================
  {
    "jpalardy/vim-slime",
    init = function()
      vim.g.slime_target = "tmux"
      vim.g.slime_dont_ask_default = 1
      vim.g.slime_default_config = {
        socket_name = "default",
        target_pane = ":.1",
      }
    end,
  },

  -- ============================================================================
  -- Motion Plugins
  -- ============================================================================
  {
    "folke/flash.nvim",
    event = "VeryLazy",
    ---@type Flash.Config
    opts = {},
    keys = {
      { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
      { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
      { "r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
      { "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
      { "<c-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash Search" },
    },
  },

  {
    "tpope/vim-surround",
  },

  -- ============================================================================
  -- Utilities
  -- ============================================================================
  {
    "direnv/direnv.vim",
  },

  -- ============================================================================
  -- Markdown Preview
  -- ============================================================================
  {
    "brianhuster/live-preview.nvim",
    dependencies = {
      "folke/snacks.nvim",
    },
  },

  -- ============================================================================
  -- VimWiki
  -- ============================================================================
  {
    "vimwiki/vimwiki",
    init = function()
      vim.g.vimwiki_table_mappings = 0
      vim.g.vimwiki_list = {
        {
          path = "~/.vimwiki/work",
          syntax = "markdown",
          ext = ".md",
        },
        {
          path = "~/.vimwiki/personal",
          syntax = "markdown",
          ext = ".md",
        },
      }
    end,
  },
}
