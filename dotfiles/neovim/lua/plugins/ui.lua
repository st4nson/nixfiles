-- ============================================================================
-- UI Plugins Configuration
-- ============================================================================

return {
  -- ============================================================================
  -- Colorscheme: Catppuccin
  -- auto_integrations = true and blink_cmp = { style = "bordered" } are defaults
  -- ============================================================================
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "macchiato", -- latte, frappe, macchiato, mocha
        dim_inactive = {
          enabled = true,
          shade = "dark",
          percentage = 0.15,
        },
        styles = {
          comments = { "italic" },
          conditionals = { "italic" },
          loops = {},
          functions = {},
          keywords = {},
          strings = {},
          variables = {},
          numbers = {},
          booleans = {},
          properties = {},
          types = {},
          operators = {},
        },
      })

      vim.cmd("colorscheme catppuccin-macchiato")
    end,
  },

  -- ============================================================================
  -- Status Line: Lualine
  -- ============================================================================
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("lualine").setup({
        options = {
          theme = "catppuccin-macchiato",
        },
        sections = {
          lualine_z = {
            "location",
            {
              function()
                local ok, oc = pcall(require, "opencode")
                return ok and oc.statusline() or ""
              end,
            },
          },
        },
      })
    end,
  },

  -- ============================================================================
  -- Buffer Line
  -- ============================================================================
  {
    "akinsho/bufferline.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("bufferline").setup({
        options = {
          diagnostics = "nvim_lsp",
        },
      })
    end,
  },

  -- ============================================================================
  -- Dev Icons
  -- ============================================================================
  {
    "nvim-tree/nvim-web-devicons",
    config = function()
      require("nvim-web-devicons").setup({
        default = true,
      })
    end,
  },

  -- ============================================================================
  -- Colorizer (actively maintained fork; replaces unmaintained norcalli fork)
  -- Works alongside Neovim 0.12's native vim.lsp.document_color for non-LSP files
  -- ============================================================================
  {
    "catgoose/nvim-colorizer.lua",
    event = "BufReadPre",
    opts = {},
  },

  -- ============================================================================
  -- Noice: Better UI for messages, cmdline and popupmenu
  -- Uses snacks.notifier backend automatically (no nvim-notify needed).
  -- ============================================================================
  {
    "folke/noice.nvim",
    dependencies = {
      "MunifTanjim/nui.nvim",
    },
    config = function()
      require("noice").setup({
        lsp = {
          override = {
            ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          },
        },
        presets = {
          bottom_search = false,
          command_palette = true,
          long_message_to_split = true,
          inc_rename = false,
          lsp_doc_border = true,
        },
        views = {
          cmdline_popup = {
            position = {
              row = "35%",
              col = "50%",
            },
          },
        },
        routes = {
          {
            view = "mini",
            filter = {
              event = "msg_show",
              any = {
                { kind = "progress", find = "written" },
                { kind = "", find = "written" },
              },
            },
          },
        },
      })
    end,
  },
}
