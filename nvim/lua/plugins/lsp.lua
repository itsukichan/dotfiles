return {
  -- mason: LSP サーバーのインストーラー
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },

  -- mason と lspconfig の橋渡し
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim", "neovim/nvim-lspconfig" },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {
          "html",
          "cssls",
          "ts_ls",
          "rust_analyzer",
          "pyright",
          "gopls",
          "lua_ls",
          "bashls",
          "jsonls",
          "yamlls",
          "dockerls",
          "tailwindcss",
          "intelephense",
          "vue_ls",
          "astro",
          "emmet_ls",
        },
      })

      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      local servers = { "html", "cssls", "ts_ls", "rust_analyzer", "pyright", "gopls", "lua_ls", "bashls", "jsonls", "yamlls", "dockerls", "tailwindcss", "intelephense", "astro", "emmet_ls" }
      for _, server in ipairs(servers) do
        vim.lsp.config(server, {
          capabilities = capabilities,
        })
        vim.lsp.enable(server)
      end

      -- vue_ls: hybridMode を無効にして単独動作させる
      vim.lsp.config("vue_ls", {
        capabilities = capabilities,
        init_options = {
          vue = {
            hybridMode = false,
          },
        },
      })
      vim.lsp.enable("vue_ls")
    end,
  },

  -- LSP のキーマップ
  {
    "neovim/nvim-lspconfig",
    config = function()
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local opts = { buffer = args.buf }
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
          vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
          vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
          vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
          vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)
        end,
      })
    end,
  },
}
