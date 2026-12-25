-- ============================================================================
-- Keymaps Configuration
-- ============================================================================

local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- ============================================================================
-- Buffer Navigation
-- ============================================================================

keymap("n", "<leader>[", ":bprevious<CR>", opts) -- Previous buffer
keymap("n", "<leader>]", ":bnext<CR>", opts)     -- Next buffer
keymap("n", "<leader>;", function()
  Snacks.bufdelete()
end, { desc = "Delete buffer (keep layout)" })

-- ============================================================================
-- File Tree (NvimTree)
-- ============================================================================

keymap("n", "<F7>", ":NvimTreeToggle<CR>", opts)           -- Toggle file tree
keymap("n", "<leader><F7>", ":NvimTreeFindFile<CR>", opts) -- Find current file in tree

-- ============================================================================
-- Floating Terminal (snacks.terminal, replaces vim-floaterm)
-- ============================================================================

local float_term_opts = {
  win = {
    position = "float",
    width = 0.9,
    height = 0.8,
    border = "rounded",
  },
}

local function toggle_float_term()
  Snacks.terminal.toggle(nil, float_term_opts)
end

local function next_float_term()
  local terms = Snacks.terminal.list()
  if #terms == 0 then
    toggle_float_term()
    return
  end
  local cur_buf = vim.api.nvim_get_current_buf()
  local next_idx = 1
  for i, term in ipairs(terms) do
    if term.buf == cur_buf then
      term:hide()
      next_idx = (i % #terms) + 1
      break
    end
  end
  terms[next_idx]:show():focus()
end

-- Normal-mode <leader>e kept for muscle memory; <C-/> works in both normal and
-- terminal mode without adding backslash (<leader>) input lag in terminals.
keymap("n", "<leader>e", toggle_float_term, { desc = "Toggle floating terminal" })
keymap({ "n", "t" }, "<C-/>", toggle_float_term, { desc = "Toggle floating terminal" })
keymap({ "n", "t" }, "<C-_>", toggle_float_term, { desc = "Toggle floating terminal" })
keymap("n", "<leader>ftn", next_float_term, { desc = "Next terminal" })

-- ============================================================================
-- Picker (snacks.picker, replaces Telescope)
-- ============================================================================

keymap("n", "<C-p>", function() Snacks.picker.files() end, { desc = "Find files" })
keymap("n", "<leader>'", function() Snacks.picker.buffers() end, { desc = "Find buffers" })
keymap("n", "<leader>q", function() Snacks.picker.tags() end, { desc = "Find tags" })
keymap("n", "<leader>=", function() Snacks.picker.recent() end, { desc = "Recent files" })
keymap("n", "<leader>se", function() Snacks.picker.grep() end, { desc = "Live grep" })
keymap("n", "<leader>gs", function() Snacks.picker.git_status() end, { desc = "Git status" })

-- ============================================================================
-- LSP Keymaps
-- ============================================================================
-- Note: LSP keymaps are configured in lua/plugins/lsp.lua via LspAttach autocmd
-- This ensures they only load when LSP attaches to a buffer.

-- ============================================================================
-- Diagnostic Navigation
-- ============================================================================
-- [d and ]d use Neovim's built-in vim.diagnostic.jump mappings; on_jump opens
-- the cursor diagnostic float without triggering 0.12's deprecated `float = true`.

vim.diagnostic.config({
  jump = {
    on_jump = function(_, bufnr)
      vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor", focus = false })
    end,
  },
})

keymap("n", "<space>e", vim.diagnostic.open_float, { desc = "Open diagnostic float" })
keymap("n", "<space>q", vim.diagnostic.setloclist, { desc = "Diagnostic location list" })
