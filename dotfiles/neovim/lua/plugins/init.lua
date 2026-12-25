-- ============================================================================
-- Core Foundation Plugins
-- ============================================================================

return {
  -- ==========================================================================
  -- Snacks.nvim: Unified picker, terminal, bufdelete, notifier, and input UI
  -- Replaces telescope.nvim, telescope-ui-select, vim-floaterm, vim-bufkill,
  -- and nvim-notify.
  -- ==========================================================================
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    ---@type snacks.Config
    opts = {
      bufdelete = { enabled = true },
      input = { enabled = true },
      notifier = { enabled = true },
      picker = {
        enabled = true,
        ui_select = true,
        sources = {
          files = {
            follow = true,
          },
          buffers = {
            win = {
              input = {
                keys = {
                  ["<c-d>"] = { "bufdelete", mode = { "n", "i" } },
                },
              },
            },
          },
        },
      },
      terminal = { enabled = true },
    },
  },
}
