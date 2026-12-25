-- ============================================================================
-- Neovim Options Configuration
-- ============================================================================

local opt = vim.opt

-- ============================================================================
-- Editor Behavior
-- ============================================================================

opt.mouse = "a"                     -- Enable mouse support
opt.updatetime = 250                -- Update interval (ms) for CursorHold events
opt.synmaxcol = 250                 -- Syntax highlighting only for first 250 chars (performance)

-- ============================================================================
-- Indentation
-- ============================================================================

opt.tabstop = 4                     -- Number of spaces that a <Tab> counts for
opt.shiftwidth = 4                  -- Number of spaces to use for each step of (auto)indent
opt.expandtab = true                -- Use spaces instead of tabs

-- ============================================================================
-- Display
-- ============================================================================

opt.number = true                   -- Show line numbers
opt.colorcolumn = "121"             -- Highlight column 121
opt.scrolloff = 4                   -- Minimum lines to keep above/below cursor
opt.winborder = "rounded"           -- Default rounded borders on floating windows

-- Show trailing whitespace and tabs (replaces vim-better-whitespace)
opt.list = true
opt.listchars = {
  eol = "↵",
  trail = "•",
  tab = "| ",
}

-- ============================================================================
-- Search
-- ============================================================================

opt.ignorecase = true               -- Ignore case in search patterns
opt.smartcase = true                -- Override ignorecase if search contains uppercase

-- ============================================================================
-- System Integration
-- ============================================================================

opt.clipboard = "unnamedplus"       -- Use system clipboard

-- ============================================================================
-- Undo and Backup
-- ============================================================================

-- Persistent undo (Neovim defaults undodir to stdpath("state") .. "/undo//")
opt.undofile = true

-- Disable swap and backup files
opt.swapfile = false
opt.backup = false
opt.writebackup = false
