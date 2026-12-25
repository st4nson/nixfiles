-- ============================================================================
-- Autocommands Configuration
-- ============================================================================

-- ============================================================================
-- Go Development (native gopls organizeImports + format, replaces go.nvim)
-- ============================================================================

local go_format_grp = vim.api.nvim_create_augroup("GoFormat", { clear = true })
vim.api.nvim_create_autocmd("BufWritePre", {
  group = go_format_grp,
  pattern = "*.go",
  callback = function(ev)
    local clients = vim.lsp.get_clients({ bufnr = ev.buf, name = "gopls" })
    if #clients == 0 then
      return
    end
    local enc = clients[1].offset_encoding or "utf-16"
    local params = vim.lsp.util.make_range_params(0, enc)
    params.context = { only = { "source.organizeImports" } }
    local result = vim.lsp.buf_request_sync(ev.buf, "textDocument/codeAction", params, 1000)
    for cid, res in pairs(result or {}) do
      for _, r in pairs(res.result or {}) do
        if r.edit then
          local client = vim.lsp.get_client_by_id(cid)
          vim.lsp.util.apply_workspace_edit(r.edit, (client and client.offset_encoding) or enc)
        end
      end
    end
    vim.lsp.buf.format({ bufnr = ev.buf, async = false })
  end,
})

-- ============================================================================
-- Terraform
-- ============================================================================

local terraform_format_grp = vim.api.nvim_create_augroup("TerraformFormat", { clear = true })
vim.api.nvim_create_autocmd("BufWritePre", {
  group = terraform_format_grp,
  pattern = { "*.tf", "*.tfvars" },
  callback = function(ev)
    vim.lsp.buf.format({ bufnr = ev.buf, async = false })
  end,
})

-- ============================================================================
-- Treesitter Highlighting & Filetype Indentation
-- ============================================================================

-- Neovim 0.12 only auto-starts Treesitter for a few bundled filetypes;
-- start it whenever an installed parser exists for the buffer's filetype.
local ts_grp = vim.api.nvim_create_augroup("TreesitterStart", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
  group = ts_grp,
  callback = function(ev)
    pcall(vim.treesitter.start, ev.buf)
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = ts_grp,
  pattern = { "go" },
  callback = function()
    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})

-- Replaces LnL7/vim-nix indentation (Neovim 0.12 ships built-in ftplugin/nix.vim)
vim.api.nvim_create_autocmd("FileType", {
  group = ts_grp,
  pattern = { "nix" },
  callback = function()
    vim.bo.shiftwidth = 2
    vim.bo.softtabstop = 2
    vim.bo.tabstop = 2
    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})

-- ============================================================================
-- Relative Line Numbers (replaces vim-numbertoggle)
-- ============================================================================

local numtoggle_grp = vim.api.nvim_create_augroup("NumberToggle", { clear = true })
vim.api.nvim_create_autocmd({ "BufEnter", "FocusGained", "InsertLeave", "WinEnter" }, {
  group = numtoggle_grp,
  callback = function()
    if vim.wo.number and vim.api.nvim_get_mode().mode ~= "i" then
      vim.wo.relativenumber = true
    end
  end,
})
vim.api.nvim_create_autocmd({ "BufLeave", "FocusLost", "InsertEnter", "WinLeave" }, {
  group = numtoggle_grp,
  callback = function()
    if vim.wo.number then
      vim.wo.relativenumber = false
    end
  end,
})

-- ============================================================================
-- Whitespace Utility (replaces :StripWhitespace from vim-better-whitespace)
-- ============================================================================

vim.api.nvim_create_user_command("StripWhitespace", function()
  local view = vim.fn.winsaveview()
  vim.cmd([[%s/\s\+$//e]])
  vim.fn.winrestview(view)
end, { desc = "Strip trailing whitespace in current buffer" })
