-- ============================================================================
-- LSP & Treesitter Configuration
-- ============================================================================

return {
  -- ============================================================================
  -- LSP Config
  -- ============================================================================
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "saghen/blink.cmp",
      "rmagatti/goto-preview",
      "b0o/schemastore.nvim",
    },
    config = function()
      local capabilities = require("blink.cmp").get_lsp_capabilities()

      -- Native Neovim 0.12 LSP features
      vim.lsp.codelens.enable(true)
      vim.lsp.document_color.enable(true)
      vim.lsp.linked_editing_range.enable(true)

      -- ======================================================================
      -- LSP Keymaps & Buffer Capabilities (set on attach)
      -- ======================================================================
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
        callback = function(ev)
          local opts = { buffer = ev.buf }
          local client = vim.lsp.get_client_by_id(ev.data.client_id)

          if client and client:supports_method("textDocument/inlayHint", ev.buf) then
            vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
          end

          -- Buffer-local mappings (K, grn, gra, grt, grx, gO are native in 0.11/0.12)
          vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
          vim.keymap.set("n", "gd", require("goto-preview").goto_preview_definition, opts)
          vim.keymap.set("n", "gri", function() Snacks.picker.lsp_implementations() end, opts)
          vim.keymap.set("n", "grr", function() Snacks.picker.lsp_references() end, opts)
          -- Manual signature trigger; auto-popup is handled by noice.nvim on `(` and `,`.
          vim.keymap.set({ "n", "i" }, "<C-k>", vim.lsp.buf.signature_help, opts)
          vim.keymap.set("n", "<space>D", vim.lsp.buf.type_definition, opts)
          vim.keymap.set("n", "<space>rn", vim.lsp.buf.rename, opts)
          vim.keymap.set({ "n", "v" }, "<space>ca", vim.lsp.buf.code_action, opts)
          vim.keymap.set("n", "<space>f", function()
            vim.lsp.buf.format({ async = true })
          end, opts)
          vim.keymap.set("n", "<space>ih", function()
            local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf })
            vim.lsp.inlay_hint.enable(not enabled, { bufnr = ev.buf })
          end, { buffer = ev.buf, desc = "Toggle LSP inlay hints" })
          vim.keymap.set("n", "<space>wa", vim.lsp.buf.add_workspace_folder, opts)
          vim.keymap.set("n", "<space>wr", vim.lsp.buf.remove_workspace_folder, opts)
          vim.keymap.set("n", "<space>wl", function()
            print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
          end, opts)
        end,
      })

      -- ======================================================================
      -- LSP Server Configurations
      -- ======================================================================
      local lsp_default_config = { capabilities = capabilities }

      local servers = {
        -- JSON
        jsonls = {
          settings = {
            json = {
              schemas = require("schemastore").json.schemas(),
              validate = { enable = true },
            },
          },
        },

        -- YAML
        yamlls = {
          settings = {
            yaml = {
              -- Disable built-in schema store fetch; use bundled catalog from schemastore.nvim
              schemaStore = {
                enable = false,
                url = "",
              },
              schemas = vim.tbl_extend(
                "force",
                require("schemastore").yaml.schemas(),
                {
                  -- Bundled k8s schema from yaml-language-server itself.
                  -- Updates when the Nix yaml-language-server package updates.
                  kubernetes = {
                    "*.k8s.yaml",
                    "*.k8s.yml",
                    "**/kubectl-edit-*.yaml",
                  },
                }
              ),
              keyOrdering = false,
            },
          },
        },

        -- Lua (for editing Neovim config itself)
        lua_ls = {
          settings = {
            Lua = {
              runtime = { version = "LuaJIT" },
              diagnostics = { globals = { "vim", "Snacks" } },
              workspace = {
                library = { vim.env.VIMRUNTIME },
                checkThirdParty = false,
              },
              telemetry = { enable = false },
            },
          },
        },

        -- Terraform (terraform-ls reads init_options, not workspace settings)
        terraformls = {
          init_options = {
            indexing = {
              ignorePaths = { ".terraform" },
              ignoreDirectoryNames = { ".terraform", "examples", "tests" },
            },
          },
        },

        -- TypeScript/JavaScript
        ts_ls = {},

        -- Go (uses nvim-lspconfig default filetypes: go, gomod, gowork, gotmpl)
        gopls = {
          cmd = { "gopls", "--remote=auto" },
          flags = {
            allow_incremental_sync = true,
            debounce_text_changes = 500,
          },
          settings = {
            gopls = {
              directoryFilters = {
                "-**/.git",
                "-**/.testenv",
                "-**/bin",
                "-**/node_modules",
                "-**/.direnv",
              },
              analyses = {
                unusedparams = true,
                unreachable = false,
              },
              codelenses = {
                generate = true,
                gc_details = false,
                test = true,
                tidy = true,
              },
              hints = {
                assignVariableTypes = true,
                compositeLiteralFields = true,
                compositeLiteralTypes = true,
                constantValues = true,
                functionTypeParameters = true,
                parameterNames = true,
                rangeVariableTypes = true,
              },
              usePlaceholders = true,
              completeUnimported = true,
              staticcheck = true,
              matcher = "fuzzy",
              diagnosticsDelay = "500ms",
              symbolMatcher = "fuzzy",
              gofumpt = false,
              buildFlags = { "-tags", "lint" },
            },
          },
        },
      }

      for server, config in pairs(servers) do
        vim.lsp.config(server, vim.tbl_deep_extend("force", lsp_default_config, config))
        vim.lsp.enable(server)
      end
    end,
  },

  -- ============================================================================
  -- Goto Preview
  -- ============================================================================
  {
    "rmagatti/goto-preview",
    config = function()
      require("goto-preview").setup({
        references = {
          provider = "snacks",
        },
      })
    end,
  },

  -- ============================================================================
  -- Treesitter
  -- ============================================================================
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").install({
        "bash",
        "css",
        "diff",
        "dockerfile",
        "gitcommit",
        "gitignore",
        "go",
        "gomod",
        "gosum",
        "gowork",
        "hcl",
        "html",
        "javascript",
        "json",
        "lua",
        "markdown",
        "markdown_inline",
        "nix",
        "query",
        "regex",
        "terraform",
        "tsx",
        "typescript",
        "vim",
        "vimdoc",
        "yaml",
      })
    end,
  },

  {
    "towolf/vim-helm",
  },
}
