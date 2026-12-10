-- LSP: native Neovim 0.12 client via nvim-lspconfig + Mason.
-- No servers are installed automatically; use :MasonInstall or :LspInstall.
return {
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      {
        "mason-org/mason-lspconfig.nvim",
        opts = { automatic_enable = true },
      },
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      -- Give blink/cmp the capabilities it needs. cmp-nvim-lsp is tiny and
      -- only provides the capability table here.
      vim.lsp.config("*", {
        capabilities = require("cmp_nvim_lsp").default_capabilities(),
      })

      -- Enable system-installed servers automatically. Mason-installed ones
      -- are enabled by mason-lspconfig.
      local servers = {
        bashls = "bash-language-server",
        clangd = "clangd",
        cssls = "vscode-css-language-server",
        gopls = "gopls",
        html = "vscode-html-language-server",
        jsonls = "vscode-json-language-server",
        lua_ls = "lua-language-server",
        pyright = "pyright-langserver",
        rust_analyzer = "rust-analyzer",
        ts_ls = "typescript-language-server",
        yamlls = "yaml-language-server",
      }

      for server, exe in pairs(servers) do
        if vim.fn.executable(exe) == 1 then
          vim.lsp.enable(server)
        end
      end

      -- Neovim-specific Lua settings.
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            diagnostics = { globals = { "vim" } },
            telemetry = { enable = false },
            workspace = { checkThirdParty = false },
          },
        },
      })

      -- Buffer-local LSP keymaps.
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(event)
          local function map(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = event.buf, desc = desc })
          end

          map("gd", vim.lsp.buf.definition, "Go to definition")
          map("gD", vim.lsp.buf.declaration, "Go to declaration")
          map("gr", vim.lsp.buf.references, "References")
          map("gi", vim.lsp.buf.implementation, "Implementation")
          map("K", vim.lsp.buf.hover, "Hover")
          map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
          map("<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("<leader>cf", function()
            vim.lsp.buf.format({ async = true })
          end, "Format buffer")
          map("<leader>td", vim.diagnostic.open_float, "Line diagnostics")
          map("[d", function()
            vim.diagnostic.jump({ count = -1 })
          end, "Previous diagnostic")
          map("]d", function()
            vim.diagnostic.jump({ count = 1 })
          end, "Next diagnostic")
          map("[e", function()
            vim.diagnostic.jump({ count = -1, severity = vim.diagnostic.severity.ERROR })
          end, "Previous error")
          map("]e", function()
            vim.diagnostic.jump({ count = 1, severity = vim.diagnostic.severity.ERROR })
          end, "Next error")
        end,
      })

      -- Optional format-on-save for servers that support formatting.
      vim.api.nvim_create_autocmd("BufWritePre", {
        callback = function(args)
          if not vim.g.autoformat then
            return
          end
          local clients = vim.lsp.get_clients({
            bufnr = args.buf,
            method = "textDocument/formatting",
          })
          if #clients > 0 then
            vim.lsp.buf.format({ bufnr = args.buf, async = false })
          end
        end,
      })

      vim.keymap.set("n", "<leader>uf", function()
        vim.g.autoformat = not vim.g.autoformat
        vim.notify("Format on save: " .. (vim.g.autoformat and "enabled" or "disabled"))
      end, { desc = "Toggle format on save" })
    end,
  },
}
