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
      -- ここにあるものは、入っていなければ自動で入る。外すときは、この一覧からも消す
      local servers = {
        -- Web
        "html", "cssls", "cssmodules_ls", "ts_ls", "eslint", "tailwindcss",
        "astro", "vue_ls", "emmet_language_server",
        -- ほかの言語
        "rust_analyzer", "pyright", "ruff", "gopls", "lua_ls", "bashls",
        -- 設定ファイルと文書
        "jsonls", "yamlls", "taplo", "dockerls", "docker_compose_language_service", "marksman",
      }

      vim.lsp.config("*", {
        capabilities = require("cmp_nvim_lsp").default_capabilities(),
      })

      -- Vue ファイルの中の TypeScript は、vue_ls が ts_ls に任せる。
      -- そのため、ts_ls に Vue 用のプラグインを足す
      vim.lsp.config("ts_ls", {
        filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
        init_options = {
          hostInfo = "neovim",
          plugins = {
            {
              name = "@vue/typescript-plugin",
              location = vim.fn.stdpath("data")
                .. "/mason/packages/vue-language-server/node_modules/@vue/language-server",
              languages = { "vue" },
            },
          },
        },
      })

      require("mason-lspconfig").setup({ ensure_installed = servers })
      vim.lsp.enable(servers)

      -- solargraph は Ruby の版ごとに要るので、Mason ではなく mise が Ruby と一緒に入れる
      -- （mise/config.toml の postinstall）
      vim.lsp.enable("solargraph")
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
