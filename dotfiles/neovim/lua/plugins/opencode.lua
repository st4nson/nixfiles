-- ============================================================================
-- OpenCode v2 AI Assistant Integration
-- ============================================================================

return {
  {
    "NickvanDyke/opencode.nvim",
    lazy = false,
    init = function()
      -- Required for buffer auto-reload when OpenCode edits files on disk
      vim.o.autoread = true

      ---@type opencode.Opts
      vim.g.opencode_opts = {
        reload = {
          enabled = true,
        },
        quickfix = {
          enabled = true,
          open = "first",
        },
      }
    end,
    config = function()
      local opencode_cmd = "opencode2"
      ---@type snacks.terminal.Opts
      local snacks_terminal_opts = {
        win = {
          position = "right",
          enter = false,
        },
      }

      -- Toggle OpenCode side terminal
      vim.keymap.set("n", "<leader>co", function()
        Snacks.terminal.toggle(opencode_cmd, snacks_terminal_opts)
      end, { desc = "Toggle opencode2" })

      -- Mention operators (motion / visual selection / current line / current file)
      vim.keymap.set({ "n", "x" }, "go", function()
        return require("opencode").operator()
      end, { desc = "Mention motion/selection to OpenCode", expr = true })

      vim.keymap.set("n", "goo", function()
        return require("opencode").operator() .. "_"
      end, { desc = "Mention current line to OpenCode", expr = true })

      vim.keymap.set("n", "<leader>go", function()
        local path = vim.api.nvim_buf_get_name(0)
        if path ~= "" then
          require("opencode").mention(path)
        end
      end, { desc = "Mention current file to OpenCode" })
    end,
  },
}
